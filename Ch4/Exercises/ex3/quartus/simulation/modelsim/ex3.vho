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

-- DATE "06/25/2022 21:39:59"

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

ENTITY 	ex3 IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	LED : BUFFER std_logic_vector(9 DOWNTO 0)
	);
END ex3;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ex3 IS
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
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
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
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \key_debounce|shift[1]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \key_debounce|init_state~q\ : std_logic;
SIGNAL \key_debounce|shift[2]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[3]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[4]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[5]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[6]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[7]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[8]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[9]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[10]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[11]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[12]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[13]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[14]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[15]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[16]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[17]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[18]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[19]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[20]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[21]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[22]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[23]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[24]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[25]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[26]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[27]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[28]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[29]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[30]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[31]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[32]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[33]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[34]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[35]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[36]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[37]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[38]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[39]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[40]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[41]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[42]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[43]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[44]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[45]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[46]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[47]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[48]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[49]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[50]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[51]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[52]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[53]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[54]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[55]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[56]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[57]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[58]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[59]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[60]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[61]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[62]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~24_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~23_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~22_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~25_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~21_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~26_combout\ : std_logic;
SIGNAL \key_debounce|shift[63]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[64]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[65]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[66]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[67]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[68]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[69]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[70]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[71]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[72]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[73]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[74]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[75]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[76]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[77]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[78]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[79]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[80]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[81]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[82]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[83]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[84]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[85]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[86]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[87]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[88]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[89]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[90]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[91]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[92]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[93]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[94]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[95]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[96]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[97]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[98]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[99]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[100]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[101]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[102]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[103]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[104]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[105]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[106]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[107]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[108]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[109]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[110]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[111]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[112]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[113]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[114]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[115]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[116]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[117]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[118]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[119]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[120]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[121]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[122]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[123]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[124]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[125]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[126]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[127]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[128]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[129]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[130]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[131]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[132]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[133]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[134]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[135]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[136]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[137]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[138]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[139]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[140]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[141]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[142]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[143]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[144]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[145]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[146]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[147]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[148]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[149]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[150]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[151]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[152]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[153]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[154]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[155]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[156]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[157]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[158]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[159]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[160]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[161]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[162]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[163]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[164]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[165]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[166]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[167]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[168]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[169]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[170]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[171]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[172]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[173]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[174]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[175]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[176]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[177]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[178]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[179]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[180]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[181]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[182]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[183]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[184]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[185]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[186]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[187]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[188]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[189]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[190]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[191]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[192]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[193]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[194]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[195]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[196]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[197]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[198]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[199]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[200]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[201]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[202]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[203]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[204]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[205]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[206]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[207]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[208]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[209]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[210]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[211]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[212]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[213]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[214]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[215]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[216]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[217]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[218]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[219]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[220]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[221]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[222]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[223]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[224]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[225]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[226]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[227]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[228]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[229]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[230]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[231]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[232]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[233]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[234]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[235]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[236]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[237]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[238]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[239]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[240]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[241]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[242]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[243]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[244]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[245]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[246]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[247]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[248]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[249]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[250]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[251]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[252]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[253]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[254]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[255]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[256]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[257]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[258]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[259]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[260]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[261]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[262]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[263]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[264]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[265]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[266]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[267]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[268]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[269]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[270]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[271]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[272]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[273]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[274]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[275]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[276]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[277]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[278]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[279]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[280]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[281]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[282]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[283]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[284]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[285]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[286]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[287]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[288]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[289]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[290]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[291]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[292]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[293]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[294]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[295]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[296]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[297]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[298]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[299]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[300]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[301]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[302]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[303]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[304]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[305]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[306]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[307]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[308]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[309]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[310]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[311]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[312]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[313]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[314]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[315]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[316]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[317]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[318]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[319]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[320]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[321]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[322]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[323]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[324]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[325]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[326]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[327]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[328]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[329]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[330]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[331]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[332]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[333]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[334]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[335]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[336]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[337]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[338]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[339]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[340]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[341]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[342]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[343]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[344]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[345]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[346]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[347]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[348]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[349]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[350]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[351]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[352]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[353]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[354]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[355]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[356]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[357]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[358]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[359]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[360]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[361]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[362]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[363]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[364]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[365]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[366]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[367]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[368]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[369]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[370]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[371]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[372]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[373]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[374]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[375]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[376]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[377]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[378]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[379]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[380]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[381]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[382]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[383]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[384]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[385]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[386]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[387]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[388]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[389]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[390]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[391]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[392]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[393]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[394]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[395]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[396]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[397]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[398]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[399]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[400]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[401]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[402]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[403]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[404]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[405]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[406]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[407]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[408]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[409]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[410]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[411]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[412]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[413]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[414]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[415]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[416]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[417]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[418]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[419]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[420]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[421]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[422]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[423]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[424]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[425]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[426]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[427]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[428]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[429]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[430]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[431]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[432]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[433]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[434]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[435]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[436]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[437]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[438]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[439]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[440]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[441]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[442]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[443]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[444]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[445]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[446]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[447]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[448]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[449]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[450]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[451]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[452]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[453]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[454]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[455]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[456]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[457]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[458]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[459]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[460]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[461]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[462]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[463]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[464]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[465]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[466]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[467]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[468]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[469]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[470]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[471]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[472]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[473]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[474]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[475]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[476]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[477]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[478]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[479]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[480]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~32_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~29_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~30_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~28_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~27_combout\ : std_logic;
SIGNAL \key_debounce|shift[481]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[482]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[483]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[484]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[485]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[486]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[487]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[488]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[489]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[490]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[491]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[492]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[493]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[494]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[495]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[496]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[497]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[498]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|shift[499]~feeder_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~31_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~33_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~34_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~36_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~37_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~35_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~39_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~38_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~40_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~55_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~56_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~59_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~57_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~58_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~54_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~60_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~41_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~42_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~43_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~44_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~45_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~46_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~50_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~47_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~49_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~52_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~48_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~51_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~53_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~61_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~16_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~17_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~18_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~19_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~4_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~3_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~2_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~5_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~15_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~6_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~9_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~7_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~8_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~11_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~10_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~12_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~13_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~14_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~20_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~63_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~64_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~62_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~65_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~66_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~67_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~71_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~70_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~69_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~72_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~73_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~74_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~75_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~80_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~78_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~79_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~81_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~76_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~68_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~77_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~82_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~83_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~85_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~86_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~87_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~84_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~88_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~96_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~98_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~101_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~100_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~99_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~102_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~94_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~91_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~90_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~92_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~93_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~95_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~89_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~97_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~103_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~104_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~18_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~17_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~16_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~19_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~10_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~7_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~6_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~11_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~9_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~8_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~12_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~15_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~13_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~2_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~1_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~4_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~3_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~5_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~14_combout\ : std_logic;
SIGNAL \key_debounce|is_LOW~20_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~89_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~100_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~99_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~101_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~102_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~97_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~98_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~96_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~92_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~94_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~91_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~90_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~93_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~95_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~103_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~83_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~86_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~85_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~84_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~87_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~88_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~25_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~23_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~21_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~22_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~24_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~26_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~45_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~44_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~43_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~41_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~42_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~46_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~47_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~50_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~48_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~52_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~49_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~51_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~53_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~28_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~27_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~30_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~32_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~31_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~29_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~33_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~37_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~38_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~39_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~36_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~34_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~35_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~40_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~57_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~55_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~59_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~58_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~54_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~56_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~60_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~61_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~75_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~70_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~72_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~68_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~69_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~71_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~73_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~74_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~80_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~79_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~78_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~81_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~76_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~66_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~62_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~64_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~63_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~65_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~67_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~77_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~82_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~104_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~105_combout\ : std_logic;
SIGNAL \key_debounce|output_deb~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \SW_state.wait2~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \SW_state.wait3~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \SW_state.wait4~q\ : std_logic;
SIGNAL \SW_state.ledon~0_combout\ : std_logic;
SIGNAL \SW_state.ledon~q\ : std_logic;
SIGNAL \SW_state.wait1~0_combout\ : std_logic;
SIGNAL \SW_state.wait1~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \LED[0]~reg0_q\ : std_logic;
SIGNAL \key_debounce|shift\ : std_logic_vector(499 DOWNTO 0);
SIGNAL \key_debounce|ALT_INV_shift\ : std_logic_vector(499 DOWNTO 0);
SIGNAL \key_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW_state.wait3~q\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~104_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~103_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~102_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~101_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~100_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~99_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~98_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~97_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~96_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~95_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~94_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~93_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~92_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~91_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~90_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~89_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~88_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~87_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~86_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~85_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~84_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~83_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~82_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~81_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~80_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~79_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~78_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~77_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~76_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~75_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~74_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~73_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~72_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~71_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~70_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~69_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~68_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~67_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~66_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~65_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~64_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~63_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~62_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~61_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~60_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~59_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~58_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~57_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~56_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~55_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~54_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~53_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~52_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~51_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~50_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~49_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~48_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~47_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~46_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~45_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~44_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~43_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~42_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~41_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~40_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~39_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~38_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~37_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~36_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~35_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~34_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~33_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~32_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~31_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~30_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~29_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~28_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~27_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~26_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~25_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~24_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~23_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~22_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~21_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~20_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~19_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~18_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~17_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~16_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~15_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~14_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~13_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~12_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~11_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~10_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~9_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~8_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~7_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~6_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~5_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~4_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~3_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~2_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~1_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~104_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~103_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~102_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~101_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~100_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~99_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~98_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~97_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~96_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~95_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~94_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~93_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~92_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~91_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~90_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~89_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~88_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~87_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~86_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~85_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~84_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~83_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~82_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~81_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~80_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~79_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~78_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~77_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~76_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~75_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~74_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~73_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~72_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~71_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~70_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~69_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~68_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~67_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~66_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~65_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~64_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~63_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~62_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~61_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~60_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~59_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~58_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~57_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~56_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~55_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~54_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~53_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~52_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~51_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~50_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~49_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~48_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~47_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~46_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~45_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~44_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~43_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~42_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~41_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~40_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~39_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~38_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~37_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~36_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~35_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~34_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~33_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~32_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~31_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~30_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~29_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~28_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~27_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~26_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~25_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~24_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~23_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~22_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~21_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~20_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~19_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~18_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~17_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~16_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~15_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~14_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~13_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~12_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~11_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~10_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~9_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~8_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~7_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~6_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~5_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~4_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~3_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~2_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \key_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_state.wait2~q\ : std_logic;
SIGNAL \ALT_INV_SW_state.wait4~q\ : std_logic;
SIGNAL \key_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ALT_INV_SW_state.ledon~q\ : std_logic;
SIGNAL \ALT_INV_SW_state.wait1~q\ : std_logic;
SIGNAL \ALT_INV_LED[0]~reg0_q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
LED <= ww_LED;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\key_debounce|ALT_INV_shift\(10) <= NOT \key_debounce|shift\(10);
\key_debounce|ALT_INV_shift\(12) <= NOT \key_debounce|shift\(12);
\key_debounce|ALT_INV_shift\(14) <= NOT \key_debounce|shift\(14);
\key_debounce|ALT_INV_shift\(40) <= NOT \key_debounce|shift\(40);
\key_debounce|ALT_INV_shift\(271) <= NOT \key_debounce|shift\(271);
\key_debounce|ALT_INV_shift\(279) <= NOT \key_debounce|shift\(279);
\key_debounce|ALT_INV_shift\(287) <= NOT \key_debounce|shift\(287);
\key_debounce|ALT_INV_shift\(301) <= NOT \key_debounce|shift\(301);
\key_debounce|ALT_INV_shift\(305) <= NOT \key_debounce|shift\(305);
\key_debounce|ALT_INV_shift\(313) <= NOT \key_debounce|shift\(313);
\key_debounce|ALT_INV_shift\(317) <= NOT \key_debounce|shift\(317);
\key_debounce|ALT_INV_shift\(321) <= NOT \key_debounce|shift\(321);
\key_debounce|ALT_INV_shift\(325) <= NOT \key_debounce|shift\(325);
\key_debounce|ALT_INV_shift\(329) <= NOT \key_debounce|shift\(329);
\key_debounce|ALT_INV_shift\(237) <= NOT \key_debounce|shift\(237);
\key_debounce|ALT_INV_shift\(241) <= NOT \key_debounce|shift\(241);
\key_debounce|ALT_INV_shift\(245) <= NOT \key_debounce|shift\(245);
\key_debounce|ALT_INV_shift\(249) <= NOT \key_debounce|shift\(249);
\key_debounce|ALT_INV_shift\(259) <= NOT \key_debounce|shift\(259);
\key_debounce|ALT_INV_shift\(233) <= NOT \key_debounce|shift\(233);
\key_debounce|ALT_INV_shift\(263) <= NOT \key_debounce|shift\(263);
\key_debounce|ALT_INV_shift\(309) <= NOT \key_debounce|shift\(309);
\key_debounce|ALT_INV_shift\(209) <= NOT \key_debounce|shift\(209);
\key_debounce|ALT_INV_shift\(213) <= NOT \key_debounce|shift\(213);
\key_debounce|ALT_INV_shift\(217) <= NOT \key_debounce|shift\(217);
\key_debounce|ALT_INV_shift\(221) <= NOT \key_debounce|shift\(221);
\key_debounce|ALT_INV_shift\(225) <= NOT \key_debounce|shift\(225);
\key_debounce|ALT_INV_shift\(229) <= NOT \key_debounce|shift\(229);
\key_debounce|ALT_INV_shift\(185) <= NOT \key_debounce|shift\(185);
\key_debounce|ALT_INV_shift\(189) <= NOT \key_debounce|shift\(189);
\key_debounce|ALT_INV_shift\(193) <= NOT \key_debounce|shift\(193);
\key_debounce|ALT_INV_shift\(197) <= NOT \key_debounce|shift\(197);
\key_debounce|ALT_INV_shift\(201) <= NOT \key_debounce|shift\(201);
\key_debounce|ALT_INV_shift\(205) <= NOT \key_debounce|shift\(205);
\key_debounce|ALT_INV_shift\(161) <= NOT \key_debounce|shift\(161);
\key_debounce|ALT_INV_shift\(165) <= NOT \key_debounce|shift\(165);
\key_debounce|ALT_INV_shift\(169) <= NOT \key_debounce|shift\(169);
\key_debounce|ALT_INV_shift\(173) <= NOT \key_debounce|shift\(173);
\key_debounce|ALT_INV_shift\(177) <= NOT \key_debounce|shift\(177);
\key_debounce|ALT_INV_shift\(181) <= NOT \key_debounce|shift\(181);
\key_debounce|ALT_INV_shift\(441) <= NOT \key_debounce|shift\(441);
\key_debounce|ALT_INV_shift\(447) <= NOT \key_debounce|shift\(447);
\key_debounce|ALT_INV_shift\(457) <= NOT \key_debounce|shift\(457);
\key_debounce|ALT_INV_shift\(461) <= NOT \key_debounce|shift\(461);
\key_debounce|ALT_INV_shift\(465) <= NOT \key_debounce|shift\(465);
\key_debounce|ALT_INV_shift\(469) <= NOT \key_debounce|shift\(469);
\key_debounce|ALT_INV_shift\(473) <= NOT \key_debounce|shift\(473);
\key_debounce|ALT_INV_shift\(479) <= NOT \key_debounce|shift\(479);
\key_debounce|ALT_INV_shift\(485) <= NOT \key_debounce|shift\(485);
\key_debounce|ALT_INV_shift\(489) <= NOT \key_debounce|shift\(489);
\key_debounce|ALT_INV_shift\(497) <= NOT \key_debounce|shift\(497);
\key_debounce|ALT_INV_shift\(3) <= NOT \key_debounce|shift\(3);
\key_debounce|ALT_INV_shift\(417) <= NOT \key_debounce|shift\(417);
\key_debounce|ALT_INV_shift\(421) <= NOT \key_debounce|shift\(421);
\key_debounce|ALT_INV_shift\(425) <= NOT \key_debounce|shift\(425);
\key_debounce|ALT_INV_shift\(429) <= NOT \key_debounce|shift\(429);
\key_debounce|ALT_INV_shift\(433) <= NOT \key_debounce|shift\(433);
\key_debounce|ALT_INV_shift\(437) <= NOT \key_debounce|shift\(437);
\key_debounce|ALT_INV_shift\(383) <= NOT \key_debounce|shift\(383);
\key_debounce|ALT_INV_shift\(391) <= NOT \key_debounce|shift\(391);
\key_debounce|ALT_INV_shift\(399) <= NOT \key_debounce|shift\(399);
\key_debounce|ALT_INV_shift\(405) <= NOT \key_debounce|shift\(405);
\key_debounce|ALT_INV_shift\(409) <= NOT \key_debounce|shift\(409);
\key_debounce|ALT_INV_shift\(413) <= NOT \key_debounce|shift\(413);
\key_debounce|ALT_INV_shift\(357) <= NOT \key_debounce|shift\(357);
\key_debounce|ALT_INV_shift\(361) <= NOT \key_debounce|shift\(361);
\key_debounce|ALT_INV_shift\(365) <= NOT \key_debounce|shift\(365);
\key_debounce|ALT_INV_shift\(369) <= NOT \key_debounce|shift\(369);
\key_debounce|ALT_INV_shift\(373) <= NOT \key_debounce|shift\(373);
\key_debounce|ALT_INV_shift\(377) <= NOT \key_debounce|shift\(377);
\key_debounce|ALT_INV_shift\(333) <= NOT \key_debounce|shift\(333);
\key_debounce|ALT_INV_shift\(337) <= NOT \key_debounce|shift\(337);
\key_debounce|ALT_INV_shift\(341) <= NOT \key_debounce|shift\(341);
\key_debounce|ALT_INV_shift\(345) <= NOT \key_debounce|shift\(345);
\key_debounce|ALT_INV_shift\(349) <= NOT \key_debounce|shift\(349);
\key_debounce|ALT_INV_shift\(353) <= NOT \key_debounce|shift\(353);
\key_debounce|ALT_INV_shift\(117) <= NOT \key_debounce|shift\(117);
\key_debounce|ALT_INV_shift\(121) <= NOT \key_debounce|shift\(121);
\key_debounce|ALT_INV_shift\(125) <= NOT \key_debounce|shift\(125);
\key_debounce|ALT_INV_shift\(129) <= NOT \key_debounce|shift\(129);
\key_debounce|ALT_INV_shift\(133) <= NOT \key_debounce|shift\(133);
\key_debounce|ALT_INV_shift\(137) <= NOT \key_debounce|shift\(137);
\key_debounce|ALT_INV_shift\(141) <= NOT \key_debounce|shift\(141);
\key_debounce|ALT_INV_shift\(145) <= NOT \key_debounce|shift\(145);
\key_debounce|ALT_INV_shift\(149) <= NOT \key_debounce|shift\(149);
\key_debounce|ALT_INV_shift\(153) <= NOT \key_debounce|shift\(153);
\key_debounce|ALT_INV_shift\(157) <= NOT \key_debounce|shift\(157);
\key_debounce|ALT_INV_shift\(71) <= NOT \key_debounce|shift\(71);
\key_debounce|ALT_INV_shift\(79) <= NOT \key_debounce|shift\(79);
\key_debounce|ALT_INV_shift\(97) <= NOT \key_debounce|shift\(97);
\key_debounce|ALT_INV_shift\(101) <= NOT \key_debounce|shift\(101);
\key_debounce|ALT_INV_shift\(105) <= NOT \key_debounce|shift\(105);
\key_debounce|ALT_INV_shift\(109) <= NOT \key_debounce|shift\(109);
\key_debounce|ALT_INV_shift\(23) <= NOT \key_debounce|shift\(23);
\key_debounce|ALT_INV_shift\(31) <= NOT \key_debounce|shift\(31);
\key_debounce|ALT_INV_shift\(39) <= NOT \key_debounce|shift\(39);
\key_debounce|ALT_INV_shift\(47) <= NOT \key_debounce|shift\(47);
\key_debounce|ALT_INV_shift\(55) <= NOT \key_debounce|shift\(55);
\key_debounce|ALT_INV_shift\(63) <= NOT \key_debounce|shift\(63);
\key_debounce|ALT_INV_shift\(7) <= NOT \key_debounce|shift\(7);
\key_debounce|ALT_INV_shift\(11) <= NOT \key_debounce|shift\(11);
\key_debounce|ALT_INV_shift\(15) <= NOT \key_debounce|shift\(15);
\key_debounce|ALT_INV_shift\(19) <= NOT \key_debounce|shift\(19);
\key_debounce|ALT_INV_shift\(113) <= NOT \key_debounce|shift\(113);
\key_debounce|ALT_INV_output_deb~q\ <= NOT \key_debounce|output_deb~q\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW_state.wait3~q\ <= NOT \SW_state.wait3~q\;
\key_debounce|ALT_INV_is_LOW~104_combout\ <= NOT \key_debounce|is_LOW~104_combout\;
\key_debounce|ALT_INV_is_LOW~103_combout\ <= NOT \key_debounce|is_LOW~103_combout\;
\key_debounce|ALT_INV_is_LOW~102_combout\ <= NOT \key_debounce|is_LOW~102_combout\;
\key_debounce|ALT_INV_is_LOW~101_combout\ <= NOT \key_debounce|is_LOW~101_combout\;
\key_debounce|ALT_INV_is_LOW~100_combout\ <= NOT \key_debounce|is_LOW~100_combout\;
\key_debounce|ALT_INV_is_LOW~99_combout\ <= NOT \key_debounce|is_LOW~99_combout\;
\key_debounce|ALT_INV_is_LOW~98_combout\ <= NOT \key_debounce|is_LOW~98_combout\;
\key_debounce|ALT_INV_is_LOW~97_combout\ <= NOT \key_debounce|is_LOW~97_combout\;
\key_debounce|ALT_INV_is_LOW~96_combout\ <= NOT \key_debounce|is_LOW~96_combout\;
\key_debounce|ALT_INV_is_LOW~95_combout\ <= NOT \key_debounce|is_LOW~95_combout\;
\key_debounce|ALT_INV_is_LOW~94_combout\ <= NOT \key_debounce|is_LOW~94_combout\;
\key_debounce|ALT_INV_is_LOW~93_combout\ <= NOT \key_debounce|is_LOW~93_combout\;
\key_debounce|ALT_INV_is_LOW~92_combout\ <= NOT \key_debounce|is_LOW~92_combout\;
\key_debounce|ALT_INV_is_LOW~91_combout\ <= NOT \key_debounce|is_LOW~91_combout\;
\key_debounce|ALT_INV_is_LOW~90_combout\ <= NOT \key_debounce|is_LOW~90_combout\;
\key_debounce|ALT_INV_is_LOW~89_combout\ <= NOT \key_debounce|is_LOW~89_combout\;
\key_debounce|ALT_INV_is_LOW~88_combout\ <= NOT \key_debounce|is_LOW~88_combout\;
\key_debounce|ALT_INV_is_LOW~87_combout\ <= NOT \key_debounce|is_LOW~87_combout\;
\key_debounce|ALT_INV_is_LOW~86_combout\ <= NOT \key_debounce|is_LOW~86_combout\;
\key_debounce|ALT_INV_is_LOW~85_combout\ <= NOT \key_debounce|is_LOW~85_combout\;
\key_debounce|ALT_INV_is_LOW~84_combout\ <= NOT \key_debounce|is_LOW~84_combout\;
\key_debounce|ALT_INV_is_LOW~83_combout\ <= NOT \key_debounce|is_LOW~83_combout\;
\key_debounce|ALT_INV_is_LOW~82_combout\ <= NOT \key_debounce|is_LOW~82_combout\;
\key_debounce|ALT_INV_is_LOW~81_combout\ <= NOT \key_debounce|is_LOW~81_combout\;
\key_debounce|ALT_INV_is_LOW~80_combout\ <= NOT \key_debounce|is_LOW~80_combout\;
\key_debounce|ALT_INV_is_LOW~79_combout\ <= NOT \key_debounce|is_LOW~79_combout\;
\key_debounce|ALT_INV_is_LOW~78_combout\ <= NOT \key_debounce|is_LOW~78_combout\;
\key_debounce|ALT_INV_is_LOW~77_combout\ <= NOT \key_debounce|is_LOW~77_combout\;
\key_debounce|ALT_INV_is_LOW~76_combout\ <= NOT \key_debounce|is_LOW~76_combout\;
\key_debounce|ALT_INV_is_LOW~75_combout\ <= NOT \key_debounce|is_LOW~75_combout\;
\key_debounce|ALT_INV_is_LOW~74_combout\ <= NOT \key_debounce|is_LOW~74_combout\;
\key_debounce|ALT_INV_is_LOW~73_combout\ <= NOT \key_debounce|is_LOW~73_combout\;
\key_debounce|ALT_INV_is_LOW~72_combout\ <= NOT \key_debounce|is_LOW~72_combout\;
\key_debounce|ALT_INV_is_LOW~71_combout\ <= NOT \key_debounce|is_LOW~71_combout\;
\key_debounce|ALT_INV_is_LOW~70_combout\ <= NOT \key_debounce|is_LOW~70_combout\;
\key_debounce|ALT_INV_is_LOW~69_combout\ <= NOT \key_debounce|is_LOW~69_combout\;
\key_debounce|ALT_INV_is_LOW~68_combout\ <= NOT \key_debounce|is_LOW~68_combout\;
\key_debounce|ALT_INV_is_LOW~67_combout\ <= NOT \key_debounce|is_LOW~67_combout\;
\key_debounce|ALT_INV_is_LOW~66_combout\ <= NOT \key_debounce|is_LOW~66_combout\;
\key_debounce|ALT_INV_is_LOW~65_combout\ <= NOT \key_debounce|is_LOW~65_combout\;
\key_debounce|ALT_INV_is_LOW~64_combout\ <= NOT \key_debounce|is_LOW~64_combout\;
\key_debounce|ALT_INV_is_LOW~63_combout\ <= NOT \key_debounce|is_LOW~63_combout\;
\key_debounce|ALT_INV_is_LOW~62_combout\ <= NOT \key_debounce|is_LOW~62_combout\;
\key_debounce|ALT_INV_is_LOW~61_combout\ <= NOT \key_debounce|is_LOW~61_combout\;
\key_debounce|ALT_INV_is_LOW~60_combout\ <= NOT \key_debounce|is_LOW~60_combout\;
\key_debounce|ALT_INV_is_LOW~59_combout\ <= NOT \key_debounce|is_LOW~59_combout\;
\key_debounce|ALT_INV_is_LOW~58_combout\ <= NOT \key_debounce|is_LOW~58_combout\;
\key_debounce|ALT_INV_is_LOW~57_combout\ <= NOT \key_debounce|is_LOW~57_combout\;
\key_debounce|ALT_INV_is_LOW~56_combout\ <= NOT \key_debounce|is_LOW~56_combout\;
\key_debounce|ALT_INV_is_LOW~55_combout\ <= NOT \key_debounce|is_LOW~55_combout\;
\key_debounce|ALT_INV_is_LOW~54_combout\ <= NOT \key_debounce|is_LOW~54_combout\;
\key_debounce|ALT_INV_is_LOW~53_combout\ <= NOT \key_debounce|is_LOW~53_combout\;
\key_debounce|ALT_INV_is_LOW~52_combout\ <= NOT \key_debounce|is_LOW~52_combout\;
\key_debounce|ALT_INV_is_LOW~51_combout\ <= NOT \key_debounce|is_LOW~51_combout\;
\key_debounce|ALT_INV_is_LOW~50_combout\ <= NOT \key_debounce|is_LOW~50_combout\;
\key_debounce|ALT_INV_is_LOW~49_combout\ <= NOT \key_debounce|is_LOW~49_combout\;
\key_debounce|ALT_INV_is_LOW~48_combout\ <= NOT \key_debounce|is_LOW~48_combout\;
\key_debounce|ALT_INV_is_LOW~47_combout\ <= NOT \key_debounce|is_LOW~47_combout\;
\key_debounce|ALT_INV_is_LOW~46_combout\ <= NOT \key_debounce|is_LOW~46_combout\;
\key_debounce|ALT_INV_is_LOW~45_combout\ <= NOT \key_debounce|is_LOW~45_combout\;
\key_debounce|ALT_INV_is_LOW~44_combout\ <= NOT \key_debounce|is_LOW~44_combout\;
\key_debounce|ALT_INV_is_LOW~43_combout\ <= NOT \key_debounce|is_LOW~43_combout\;
\key_debounce|ALT_INV_is_LOW~42_combout\ <= NOT \key_debounce|is_LOW~42_combout\;
\key_debounce|ALT_INV_is_LOW~41_combout\ <= NOT \key_debounce|is_LOW~41_combout\;
\key_debounce|ALT_INV_is_LOW~40_combout\ <= NOT \key_debounce|is_LOW~40_combout\;
\key_debounce|ALT_INV_is_LOW~39_combout\ <= NOT \key_debounce|is_LOW~39_combout\;
\key_debounce|ALT_INV_is_LOW~38_combout\ <= NOT \key_debounce|is_LOW~38_combout\;
\key_debounce|ALT_INV_is_LOW~37_combout\ <= NOT \key_debounce|is_LOW~37_combout\;
\key_debounce|ALT_INV_is_LOW~36_combout\ <= NOT \key_debounce|is_LOW~36_combout\;
\key_debounce|ALT_INV_is_LOW~35_combout\ <= NOT \key_debounce|is_LOW~35_combout\;
\key_debounce|ALT_INV_is_LOW~34_combout\ <= NOT \key_debounce|is_LOW~34_combout\;
\key_debounce|ALT_INV_is_LOW~33_combout\ <= NOT \key_debounce|is_LOW~33_combout\;
\key_debounce|ALT_INV_is_LOW~32_combout\ <= NOT \key_debounce|is_LOW~32_combout\;
\key_debounce|ALT_INV_is_LOW~31_combout\ <= NOT \key_debounce|is_LOW~31_combout\;
\key_debounce|ALT_INV_is_LOW~30_combout\ <= NOT \key_debounce|is_LOW~30_combout\;
\key_debounce|ALT_INV_is_LOW~29_combout\ <= NOT \key_debounce|is_LOW~29_combout\;
\key_debounce|ALT_INV_is_LOW~28_combout\ <= NOT \key_debounce|is_LOW~28_combout\;
\key_debounce|ALT_INV_is_LOW~27_combout\ <= NOT \key_debounce|is_LOW~27_combout\;
\key_debounce|ALT_INV_is_LOW~26_combout\ <= NOT \key_debounce|is_LOW~26_combout\;
\key_debounce|ALT_INV_is_LOW~25_combout\ <= NOT \key_debounce|is_LOW~25_combout\;
\key_debounce|ALT_INV_is_LOW~24_combout\ <= NOT \key_debounce|is_LOW~24_combout\;
\key_debounce|ALT_INV_is_LOW~23_combout\ <= NOT \key_debounce|is_LOW~23_combout\;
\key_debounce|ALT_INV_is_LOW~22_combout\ <= NOT \key_debounce|is_LOW~22_combout\;
\key_debounce|ALT_INV_is_LOW~21_combout\ <= NOT \key_debounce|is_LOW~21_combout\;
\key_debounce|ALT_INV_is_LOW~20_combout\ <= NOT \key_debounce|is_LOW~20_combout\;
\key_debounce|ALT_INV_is_LOW~19_combout\ <= NOT \key_debounce|is_LOW~19_combout\;
\key_debounce|ALT_INV_is_LOW~18_combout\ <= NOT \key_debounce|is_LOW~18_combout\;
\key_debounce|ALT_INV_is_LOW~17_combout\ <= NOT \key_debounce|is_LOW~17_combout\;
\key_debounce|ALT_INV_is_LOW~16_combout\ <= NOT \key_debounce|is_LOW~16_combout\;
\key_debounce|ALT_INV_is_LOW~15_combout\ <= NOT \key_debounce|is_LOW~15_combout\;
\key_debounce|ALT_INV_is_LOW~14_combout\ <= NOT \key_debounce|is_LOW~14_combout\;
\key_debounce|ALT_INV_is_LOW~13_combout\ <= NOT \key_debounce|is_LOW~13_combout\;
\key_debounce|ALT_INV_is_LOW~12_combout\ <= NOT \key_debounce|is_LOW~12_combout\;
\key_debounce|ALT_INV_is_LOW~11_combout\ <= NOT \key_debounce|is_LOW~11_combout\;
\key_debounce|ALT_INV_is_LOW~10_combout\ <= NOT \key_debounce|is_LOW~10_combout\;
\key_debounce|ALT_INV_is_LOW~9_combout\ <= NOT \key_debounce|is_LOW~9_combout\;
\key_debounce|ALT_INV_is_LOW~8_combout\ <= NOT \key_debounce|is_LOW~8_combout\;
\key_debounce|ALT_INV_is_LOW~7_combout\ <= NOT \key_debounce|is_LOW~7_combout\;
\key_debounce|ALT_INV_is_LOW~6_combout\ <= NOT \key_debounce|is_LOW~6_combout\;
\key_debounce|ALT_INV_is_LOW~5_combout\ <= NOT \key_debounce|is_LOW~5_combout\;
\key_debounce|ALT_INV_is_LOW~4_combout\ <= NOT \key_debounce|is_LOW~4_combout\;
\key_debounce|ALT_INV_is_LOW~3_combout\ <= NOT \key_debounce|is_LOW~3_combout\;
\key_debounce|ALT_INV_is_LOW~2_combout\ <= NOT \key_debounce|is_LOW~2_combout\;
\key_debounce|ALT_INV_is_LOW~1_combout\ <= NOT \key_debounce|is_LOW~1_combout\;
\key_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \key_debounce|is_LOW~0_combout\;
\key_debounce|ALT_INV_output_deb~104_combout\ <= NOT \key_debounce|output_deb~104_combout\;
\key_debounce|ALT_INV_output_deb~103_combout\ <= NOT \key_debounce|output_deb~103_combout\;
\key_debounce|ALT_INV_output_deb~102_combout\ <= NOT \key_debounce|output_deb~102_combout\;
\key_debounce|ALT_INV_output_deb~101_combout\ <= NOT \key_debounce|output_deb~101_combout\;
\key_debounce|ALT_INV_output_deb~100_combout\ <= NOT \key_debounce|output_deb~100_combout\;
\key_debounce|ALT_INV_output_deb~99_combout\ <= NOT \key_debounce|output_deb~99_combout\;
\key_debounce|ALT_INV_output_deb~98_combout\ <= NOT \key_debounce|output_deb~98_combout\;
\key_debounce|ALT_INV_output_deb~97_combout\ <= NOT \key_debounce|output_deb~97_combout\;
\key_debounce|ALT_INV_output_deb~96_combout\ <= NOT \key_debounce|output_deb~96_combout\;
\key_debounce|ALT_INV_output_deb~95_combout\ <= NOT \key_debounce|output_deb~95_combout\;
\key_debounce|ALT_INV_output_deb~94_combout\ <= NOT \key_debounce|output_deb~94_combout\;
\key_debounce|ALT_INV_output_deb~93_combout\ <= NOT \key_debounce|output_deb~93_combout\;
\key_debounce|ALT_INV_output_deb~92_combout\ <= NOT \key_debounce|output_deb~92_combout\;
\key_debounce|ALT_INV_output_deb~91_combout\ <= NOT \key_debounce|output_deb~91_combout\;
\key_debounce|ALT_INV_output_deb~90_combout\ <= NOT \key_debounce|output_deb~90_combout\;
\key_debounce|ALT_INV_output_deb~89_combout\ <= NOT \key_debounce|output_deb~89_combout\;
\key_debounce|ALT_INV_output_deb~88_combout\ <= NOT \key_debounce|output_deb~88_combout\;
\key_debounce|ALT_INV_output_deb~87_combout\ <= NOT \key_debounce|output_deb~87_combout\;
\key_debounce|ALT_INV_output_deb~86_combout\ <= NOT \key_debounce|output_deb~86_combout\;
\key_debounce|ALT_INV_output_deb~85_combout\ <= NOT \key_debounce|output_deb~85_combout\;
\key_debounce|ALT_INV_output_deb~84_combout\ <= NOT \key_debounce|output_deb~84_combout\;
\key_debounce|ALT_INV_output_deb~83_combout\ <= NOT \key_debounce|output_deb~83_combout\;
\key_debounce|ALT_INV_output_deb~82_combout\ <= NOT \key_debounce|output_deb~82_combout\;
\key_debounce|ALT_INV_output_deb~81_combout\ <= NOT \key_debounce|output_deb~81_combout\;
\key_debounce|ALT_INV_output_deb~80_combout\ <= NOT \key_debounce|output_deb~80_combout\;
\key_debounce|ALT_INV_output_deb~79_combout\ <= NOT \key_debounce|output_deb~79_combout\;
\key_debounce|ALT_INV_output_deb~78_combout\ <= NOT \key_debounce|output_deb~78_combout\;
\key_debounce|ALT_INV_output_deb~77_combout\ <= NOT \key_debounce|output_deb~77_combout\;
\key_debounce|ALT_INV_output_deb~76_combout\ <= NOT \key_debounce|output_deb~76_combout\;
\key_debounce|ALT_INV_output_deb~75_combout\ <= NOT \key_debounce|output_deb~75_combout\;
\key_debounce|ALT_INV_output_deb~74_combout\ <= NOT \key_debounce|output_deb~74_combout\;
\key_debounce|ALT_INV_output_deb~73_combout\ <= NOT \key_debounce|output_deb~73_combout\;
\key_debounce|ALT_INV_output_deb~72_combout\ <= NOT \key_debounce|output_deb~72_combout\;
\key_debounce|ALT_INV_output_deb~71_combout\ <= NOT \key_debounce|output_deb~71_combout\;
\key_debounce|ALT_INV_output_deb~70_combout\ <= NOT \key_debounce|output_deb~70_combout\;
\key_debounce|ALT_INV_output_deb~69_combout\ <= NOT \key_debounce|output_deb~69_combout\;
\key_debounce|ALT_INV_output_deb~68_combout\ <= NOT \key_debounce|output_deb~68_combout\;
\key_debounce|ALT_INV_output_deb~67_combout\ <= NOT \key_debounce|output_deb~67_combout\;
\key_debounce|ALT_INV_output_deb~66_combout\ <= NOT \key_debounce|output_deb~66_combout\;
\key_debounce|ALT_INV_output_deb~65_combout\ <= NOT \key_debounce|output_deb~65_combout\;
\key_debounce|ALT_INV_output_deb~64_combout\ <= NOT \key_debounce|output_deb~64_combout\;
\key_debounce|ALT_INV_output_deb~63_combout\ <= NOT \key_debounce|output_deb~63_combout\;
\key_debounce|ALT_INV_output_deb~62_combout\ <= NOT \key_debounce|output_deb~62_combout\;
\key_debounce|ALT_INV_output_deb~61_combout\ <= NOT \key_debounce|output_deb~61_combout\;
\key_debounce|ALT_INV_output_deb~60_combout\ <= NOT \key_debounce|output_deb~60_combout\;
\key_debounce|ALT_INV_output_deb~59_combout\ <= NOT \key_debounce|output_deb~59_combout\;
\key_debounce|ALT_INV_output_deb~58_combout\ <= NOT \key_debounce|output_deb~58_combout\;
\key_debounce|ALT_INV_output_deb~57_combout\ <= NOT \key_debounce|output_deb~57_combout\;
\key_debounce|ALT_INV_output_deb~56_combout\ <= NOT \key_debounce|output_deb~56_combout\;
\key_debounce|ALT_INV_output_deb~55_combout\ <= NOT \key_debounce|output_deb~55_combout\;
\key_debounce|ALT_INV_output_deb~54_combout\ <= NOT \key_debounce|output_deb~54_combout\;
\key_debounce|ALT_INV_output_deb~53_combout\ <= NOT \key_debounce|output_deb~53_combout\;
\key_debounce|ALT_INV_output_deb~52_combout\ <= NOT \key_debounce|output_deb~52_combout\;
\key_debounce|ALT_INV_output_deb~51_combout\ <= NOT \key_debounce|output_deb~51_combout\;
\key_debounce|ALT_INV_output_deb~50_combout\ <= NOT \key_debounce|output_deb~50_combout\;
\key_debounce|ALT_INV_output_deb~49_combout\ <= NOT \key_debounce|output_deb~49_combout\;
\key_debounce|ALT_INV_output_deb~48_combout\ <= NOT \key_debounce|output_deb~48_combout\;
\key_debounce|ALT_INV_output_deb~47_combout\ <= NOT \key_debounce|output_deb~47_combout\;
\key_debounce|ALT_INV_output_deb~46_combout\ <= NOT \key_debounce|output_deb~46_combout\;
\key_debounce|ALT_INV_output_deb~45_combout\ <= NOT \key_debounce|output_deb~45_combout\;
\key_debounce|ALT_INV_output_deb~44_combout\ <= NOT \key_debounce|output_deb~44_combout\;
\key_debounce|ALT_INV_output_deb~43_combout\ <= NOT \key_debounce|output_deb~43_combout\;
\key_debounce|ALT_INV_output_deb~42_combout\ <= NOT \key_debounce|output_deb~42_combout\;
\key_debounce|ALT_INV_output_deb~41_combout\ <= NOT \key_debounce|output_deb~41_combout\;
\key_debounce|ALT_INV_output_deb~40_combout\ <= NOT \key_debounce|output_deb~40_combout\;
\key_debounce|ALT_INV_output_deb~39_combout\ <= NOT \key_debounce|output_deb~39_combout\;
\key_debounce|ALT_INV_output_deb~38_combout\ <= NOT \key_debounce|output_deb~38_combout\;
\key_debounce|ALT_INV_output_deb~37_combout\ <= NOT \key_debounce|output_deb~37_combout\;
\key_debounce|ALT_INV_output_deb~36_combout\ <= NOT \key_debounce|output_deb~36_combout\;
\key_debounce|ALT_INV_output_deb~35_combout\ <= NOT \key_debounce|output_deb~35_combout\;
\key_debounce|ALT_INV_output_deb~34_combout\ <= NOT \key_debounce|output_deb~34_combout\;
\key_debounce|ALT_INV_output_deb~33_combout\ <= NOT \key_debounce|output_deb~33_combout\;
\key_debounce|ALT_INV_output_deb~32_combout\ <= NOT \key_debounce|output_deb~32_combout\;
\key_debounce|ALT_INV_output_deb~31_combout\ <= NOT \key_debounce|output_deb~31_combout\;
\key_debounce|ALT_INV_output_deb~30_combout\ <= NOT \key_debounce|output_deb~30_combout\;
\key_debounce|ALT_INV_output_deb~29_combout\ <= NOT \key_debounce|output_deb~29_combout\;
\key_debounce|ALT_INV_output_deb~28_combout\ <= NOT \key_debounce|output_deb~28_combout\;
\key_debounce|ALT_INV_output_deb~27_combout\ <= NOT \key_debounce|output_deb~27_combout\;
\key_debounce|ALT_INV_output_deb~26_combout\ <= NOT \key_debounce|output_deb~26_combout\;
\key_debounce|ALT_INV_output_deb~25_combout\ <= NOT \key_debounce|output_deb~25_combout\;
\key_debounce|ALT_INV_output_deb~24_combout\ <= NOT \key_debounce|output_deb~24_combout\;
\key_debounce|ALT_INV_output_deb~23_combout\ <= NOT \key_debounce|output_deb~23_combout\;
\key_debounce|ALT_INV_output_deb~22_combout\ <= NOT \key_debounce|output_deb~22_combout\;
\key_debounce|ALT_INV_output_deb~21_combout\ <= NOT \key_debounce|output_deb~21_combout\;
\key_debounce|ALT_INV_shift\(0) <= NOT \key_debounce|shift\(0);
\key_debounce|ALT_INV_output_deb~20_combout\ <= NOT \key_debounce|output_deb~20_combout\;
\key_debounce|ALT_INV_output_deb~19_combout\ <= NOT \key_debounce|output_deb~19_combout\;
\key_debounce|ALT_INV_output_deb~18_combout\ <= NOT \key_debounce|output_deb~18_combout\;
\key_debounce|ALT_INV_output_deb~17_combout\ <= NOT \key_debounce|output_deb~17_combout\;
\key_debounce|ALT_INV_output_deb~16_combout\ <= NOT \key_debounce|output_deb~16_combout\;
\key_debounce|ALT_INV_output_deb~15_combout\ <= NOT \key_debounce|output_deb~15_combout\;
\key_debounce|ALT_INV_output_deb~14_combout\ <= NOT \key_debounce|output_deb~14_combout\;
\key_debounce|ALT_INV_output_deb~13_combout\ <= NOT \key_debounce|output_deb~13_combout\;
\key_debounce|ALT_INV_output_deb~12_combout\ <= NOT \key_debounce|output_deb~12_combout\;
\key_debounce|ALT_INV_output_deb~11_combout\ <= NOT \key_debounce|output_deb~11_combout\;
\key_debounce|ALT_INV_output_deb~10_combout\ <= NOT \key_debounce|output_deb~10_combout\;
\key_debounce|ALT_INV_output_deb~9_combout\ <= NOT \key_debounce|output_deb~9_combout\;
\key_debounce|ALT_INV_output_deb~8_combout\ <= NOT \key_debounce|output_deb~8_combout\;
\key_debounce|ALT_INV_output_deb~7_combout\ <= NOT \key_debounce|output_deb~7_combout\;
\key_debounce|ALT_INV_output_deb~6_combout\ <= NOT \key_debounce|output_deb~6_combout\;
\key_debounce|ALT_INV_output_deb~5_combout\ <= NOT \key_debounce|output_deb~5_combout\;
\key_debounce|ALT_INV_output_deb~4_combout\ <= NOT \key_debounce|output_deb~4_combout\;
\key_debounce|ALT_INV_output_deb~3_combout\ <= NOT \key_debounce|output_deb~3_combout\;
\key_debounce|ALT_INV_output_deb~2_combout\ <= NOT \key_debounce|output_deb~2_combout\;
\key_debounce|ALT_INV_output_deb~1_combout\ <= NOT \key_debounce|output_deb~1_combout\;
\key_debounce|ALT_INV_output_deb~0_combout\ <= NOT \key_debounce|output_deb~0_combout\;
\ALT_INV_SW_state.wait2~q\ <= NOT \SW_state.wait2~q\;
\ALT_INV_SW_state.wait4~q\ <= NOT \SW_state.wait4~q\;
\key_debounce|ALT_INV_init_state~q\ <= NOT \key_debounce|init_state~q\;
\ALT_INV_SW_state.ledon~q\ <= NOT \SW_state.ledon~q\;
\ALT_INV_SW_state.wait1~q\ <= NOT \SW_state.wait1~q\;
\ALT_INV_LED[0]~reg0_q\ <= NOT \LED[0]~reg0_q\;
\key_debounce|ALT_INV_shift\(265) <= NOT \key_debounce|shift\(265);
\key_debounce|ALT_INV_shift\(269) <= NOT \key_debounce|shift\(269);
\key_debounce|ALT_INV_shift\(273) <= NOT \key_debounce|shift\(273);
\key_debounce|ALT_INV_shift\(277) <= NOT \key_debounce|shift\(277);
\key_debounce|ALT_INV_shift\(281) <= NOT \key_debounce|shift\(281);
\key_debounce|ALT_INV_shift\(289) <= NOT \key_debounce|shift\(289);
\key_debounce|ALT_INV_shift\(293) <= NOT \key_debounce|shift\(293);
\key_debounce|ALT_INV_shift\(297) <= NOT \key_debounce|shift\(297);
\key_debounce|ALT_INV_shift\(356) <= NOT \key_debounce|shift\(356);
\key_debounce|ALT_INV_shift\(358) <= NOT \key_debounce|shift\(358);
\key_debounce|ALT_INV_shift\(250) <= NOT \key_debounce|shift\(250);
\key_debounce|ALT_INV_shift\(253) <= NOT \key_debounce|shift\(253);
\key_debounce|ALT_INV_shift\(254) <= NOT \key_debounce|shift\(254);
\key_debounce|ALT_INV_shift\(255) <= NOT \key_debounce|shift\(255);
\key_debounce|ALT_INV_shift\(257) <= NOT \key_debounce|shift\(257);
\key_debounce|ALT_INV_shift\(248) <= NOT \key_debounce|shift\(248);
\key_debounce|ALT_INV_shift\(261) <= NOT \key_debounce|shift\(261);
\key_debounce|ALT_INV_shift\(285) <= NOT \key_debounce|shift\(285);
\key_debounce|ALT_INV_shift\(236) <= NOT \key_debounce|shift\(236);
\key_debounce|ALT_INV_shift\(238) <= NOT \key_debounce|shift\(238);
\key_debounce|ALT_INV_shift\(240) <= NOT \key_debounce|shift\(240);
\key_debounce|ALT_INV_shift\(242) <= NOT \key_debounce|shift\(242);
\key_debounce|ALT_INV_shift\(244) <= NOT \key_debounce|shift\(244);
\key_debounce|ALT_INV_shift\(246) <= NOT \key_debounce|shift\(246);
\key_debounce|ALT_INV_shift\(224) <= NOT \key_debounce|shift\(224);
\key_debounce|ALT_INV_shift\(226) <= NOT \key_debounce|shift\(226);
\key_debounce|ALT_INV_shift\(228) <= NOT \key_debounce|shift\(228);
\key_debounce|ALT_INV_shift\(230) <= NOT \key_debounce|shift\(230);
\key_debounce|ALT_INV_shift\(232) <= NOT \key_debounce|shift\(232);
\key_debounce|ALT_INV_shift\(234) <= NOT \key_debounce|shift\(234);
\key_debounce|ALT_INV_shift\(212) <= NOT \key_debounce|shift\(212);
\key_debounce|ALT_INV_shift\(214) <= NOT \key_debounce|shift\(214);
\key_debounce|ALT_INV_shift\(216) <= NOT \key_debounce|shift\(216);
\key_debounce|ALT_INV_shift\(218) <= NOT \key_debounce|shift\(218);
\key_debounce|ALT_INV_shift\(220) <= NOT \key_debounce|shift\(220);
\key_debounce|ALT_INV_shift\(222) <= NOT \key_debounce|shift\(222);
\key_debounce|ALT_INV_shift\(449) <= NOT \key_debounce|shift\(449);
\key_debounce|ALT_INV_shift\(453) <= NOT \key_debounce|shift\(453);
\key_debounce|ALT_INV_shift\(470) <= NOT \key_debounce|shift\(470);
\key_debounce|ALT_INV_shift\(472) <= NOT \key_debounce|shift\(472);
\key_debounce|ALT_INV_shift\(474) <= NOT \key_debounce|shift\(474);
\key_debounce|ALT_INV_shift\(477) <= NOT \key_debounce|shift\(477);
\key_debounce|ALT_INV_shift\(481) <= NOT \key_debounce|shift\(481);
\key_debounce|ALT_INV_shift\(488) <= NOT \key_debounce|shift\(488);
\key_debounce|ALT_INV_shift\(490) <= NOT \key_debounce|shift\(490);
\key_debounce|ALT_INV_shift\(493) <= NOT \key_debounce|shift\(493);
\key_debounce|ALT_INV_shift\(498) <= NOT \key_debounce|shift\(498);
\key_debounce|ALT_INV_shift\(434) <= NOT \key_debounce|shift\(434);
\key_debounce|ALT_INV_shift\(436) <= NOT \key_debounce|shift\(436);
\key_debounce|ALT_INV_shift\(438) <= NOT \key_debounce|shift\(438);
\key_debounce|ALT_INV_shift\(440) <= NOT \key_debounce|shift\(440);
\key_debounce|ALT_INV_shift\(379) <= NOT \key_debounce|shift\(379);
\key_debounce|ALT_INV_shift\(444) <= NOT \key_debounce|shift\(444);
\key_debounce|ALT_INV_shift\(385) <= NOT \key_debounce|shift\(385);
\key_debounce|ALT_INV_shift\(389) <= NOT \key_debounce|shift\(389);
\key_debounce|ALT_INV_shift\(393) <= NOT \key_debounce|shift\(393);
\key_debounce|ALT_INV_shift\(397) <= NOT \key_debounce|shift\(397);
\key_debounce|ALT_INV_shift\(401) <= NOT \key_debounce|shift\(401);
\key_debounce|ALT_INV_shift\(432) <= NOT \key_debounce|shift\(432);
\key_debounce|ALT_INV_shift\(372) <= NOT \key_debounce|shift\(372);
\key_debounce|ALT_INV_shift\(374) <= NOT \key_debounce|shift\(374);
\key_debounce|ALT_INV_shift\(376) <= NOT \key_debounce|shift\(376);
\key_debounce|ALT_INV_shift\(378) <= NOT \key_debounce|shift\(378);
\key_debounce|ALT_INV_shift\(380) <= NOT \key_debounce|shift\(380);
\key_debounce|ALT_INV_shift\(381) <= NOT \key_debounce|shift\(381);
\key_debounce|ALT_INV_shift\(445) <= NOT \key_debounce|shift\(445);
\key_debounce|ALT_INV_shift\(360) <= NOT \key_debounce|shift\(360);
\key_debounce|ALT_INV_shift\(362) <= NOT \key_debounce|shift\(362);
\key_debounce|ALT_INV_shift\(364) <= NOT \key_debounce|shift\(364);
\key_debounce|ALT_INV_shift\(366) <= NOT \key_debounce|shift\(366);
\key_debounce|ALT_INV_shift\(368) <= NOT \key_debounce|shift\(368);
\key_debounce|ALT_INV_shift\(370) <= NOT \key_debounce|shift\(370);
\key_debounce|ALT_INV_shift\(73) <= NOT \key_debounce|shift\(73);
\key_debounce|ALT_INV_shift\(77) <= NOT \key_debounce|shift\(77);
\key_debounce|ALT_INV_shift\(81) <= NOT \key_debounce|shift\(81);
\key_debounce|ALT_INV_shift\(85) <= NOT \key_debounce|shift\(85);
\key_debounce|ALT_INV_shift\(89) <= NOT \key_debounce|shift\(89);
\key_debounce|ALT_INV_shift\(202) <= NOT \key_debounce|shift\(202);
\key_debounce|ALT_INV_shift\(204) <= NOT \key_debounce|shift\(204);
\key_debounce|ALT_INV_shift\(206) <= NOT \key_debounce|shift\(206);
\key_debounce|ALT_INV_shift\(208) <= NOT \key_debounce|shift\(208);
\key_debounce|ALT_INV_shift\(210) <= NOT \key_debounce|shift\(210);
\key_debounce|ALT_INV_shift\(45) <= NOT \key_debounce|shift\(45);
\key_debounce|ALT_INV_shift\(49) <= NOT \key_debounce|shift\(49);
\key_debounce|ALT_INV_shift\(53) <= NOT \key_debounce|shift\(53);
\key_debounce|ALT_INV_shift\(57) <= NOT \key_debounce|shift\(57);
\key_debounce|ALT_INV_shift\(61) <= NOT \key_debounce|shift\(61);
\key_debounce|ALT_INV_shift\(65) <= NOT \key_debounce|shift\(65);
\key_debounce|ALT_INV_shift\(21) <= NOT \key_debounce|shift\(21);
\key_debounce|ALT_INV_shift\(25) <= NOT \key_debounce|shift\(25);
\key_debounce|ALT_INV_shift\(29) <= NOT \key_debounce|shift\(29);
\key_debounce|ALT_INV_shift\(33) <= NOT \key_debounce|shift\(33);
\key_debounce|ALT_INV_shift\(37) <= NOT \key_debounce|shift\(37);
\key_debounce|ALT_INV_shift\(41) <= NOT \key_debounce|shift\(41);
\key_debounce|ALT_INV_shift\(69) <= NOT \key_debounce|shift\(69);
\key_debounce|ALT_INV_shift\(93) <= NOT \key_debounce|shift\(93);
\key_debounce|ALT_INV_shift\(9) <= NOT \key_debounce|shift\(9);
\key_debounce|ALT_INV_shift\(13) <= NOT \key_debounce|shift\(13);
\key_debounce|ALT_INV_shift\(17) <= NOT \key_debounce|shift\(17);
\key_debounce|ALT_INV_shift\(312) <= NOT \key_debounce|shift\(312);
\key_debounce|ALT_INV_shift\(314) <= NOT \key_debounce|shift\(314);
\key_debounce|ALT_INV_shift\(316) <= NOT \key_debounce|shift\(316);
\key_debounce|ALT_INV_shift\(318) <= NOT \key_debounce|shift\(318);
\key_debounce|ALT_INV_shift\(320) <= NOT \key_debounce|shift\(320);
\key_debounce|ALT_INV_shift\(324) <= NOT \key_debounce|shift\(324);
\key_debounce|ALT_INV_shift\(326) <= NOT \key_debounce|shift\(326);
\key_debounce|ALT_INV_shift\(328) <= NOT \key_debounce|shift\(328);
\key_debounce|ALT_INV_shift\(330) <= NOT \key_debounce|shift\(330);
\key_debounce|ALT_INV_shift\(332) <= NOT \key_debounce|shift\(332);
\key_debounce|ALT_INV_shift\(196) <= NOT \key_debounce|shift\(196);
\key_debounce|ALT_INV_shift\(198) <= NOT \key_debounce|shift\(198);
\key_debounce|ALT_INV_shift\(200) <= NOT \key_debounce|shift\(200);
\key_debounce|ALT_INV_shift\(306) <= NOT \key_debounce|shift\(306);
\key_debounce|ALT_INV_shift\(308) <= NOT \key_debounce|shift\(308);
\key_debounce|ALT_INV_shift\(194) <= NOT \key_debounce|shift\(194);
\key_debounce|ALT_INV_shift\(310) <= NOT \key_debounce|shift\(310);
\key_debounce|ALT_INV_shift\(322) <= NOT \key_debounce|shift\(322);
\key_debounce|ALT_INV_shift\(182) <= NOT \key_debounce|shift\(182);
\key_debounce|ALT_INV_shift\(184) <= NOT \key_debounce|shift\(184);
\key_debounce|ALT_INV_shift\(186) <= NOT \key_debounce|shift\(186);
\key_debounce|ALT_INV_shift\(188) <= NOT \key_debounce|shift\(188);
\key_debounce|ALT_INV_shift\(190) <= NOT \key_debounce|shift\(190);
\key_debounce|ALT_INV_shift\(192) <= NOT \key_debounce|shift\(192);
\key_debounce|ALT_INV_shift\(170) <= NOT \key_debounce|shift\(170);
\key_debounce|ALT_INV_shift\(172) <= NOT \key_debounce|shift\(172);
\key_debounce|ALT_INV_shift\(174) <= NOT \key_debounce|shift\(174);
\key_debounce|ALT_INV_shift\(176) <= NOT \key_debounce|shift\(176);
\key_debounce|ALT_INV_shift\(178) <= NOT \key_debounce|shift\(178);
\key_debounce|ALT_INV_shift\(180) <= NOT \key_debounce|shift\(180);
\key_debounce|ALT_INV_shift\(158) <= NOT \key_debounce|shift\(158);
\key_debounce|ALT_INV_shift\(160) <= NOT \key_debounce|shift\(160);
\key_debounce|ALT_INV_shift\(162) <= NOT \key_debounce|shift\(162);
\key_debounce|ALT_INV_shift\(164) <= NOT \key_debounce|shift\(164);
\key_debounce|ALT_INV_shift\(166) <= NOT \key_debounce|shift\(166);
\key_debounce|ALT_INV_shift\(168) <= NOT \key_debounce|shift\(168);
\key_debounce|ALT_INV_shift\(458) <= NOT \key_debounce|shift\(458);
\key_debounce|ALT_INV_shift\(460) <= NOT \key_debounce|shift\(460);
\key_debounce|ALT_INV_shift\(462) <= NOT \key_debounce|shift\(462);
\key_debounce|ALT_INV_shift\(464) <= NOT \key_debounce|shift\(464);
\key_debounce|ALT_INV_shift\(466) <= NOT \key_debounce|shift\(466);
\key_debounce|ALT_INV_shift\(468) <= NOT \key_debounce|shift\(468);
\key_debounce|ALT_INV_shift\(482) <= NOT \key_debounce|shift\(482);
\key_debounce|ALT_INV_shift\(484) <= NOT \key_debounce|shift\(484);
\key_debounce|ALT_INV_shift\(486) <= NOT \key_debounce|shift\(486);
\key_debounce|ALT_INV_shift\(496) <= NOT \key_debounce|shift\(496);
\key_debounce|ALT_INV_shift\(4) <= NOT \key_debounce|shift\(4);
\key_debounce|ALT_INV_shift\(6) <= NOT \key_debounce|shift\(6);
\key_debounce|ALT_INV_shift\(420) <= NOT \key_debounce|shift\(420);
\key_debounce|ALT_INV_shift\(422) <= NOT \key_debounce|shift\(422);
\key_debounce|ALT_INV_shift\(424) <= NOT \key_debounce|shift\(424);
\key_debounce|ALT_INV_shift\(426) <= NOT \key_debounce|shift\(426);
\key_debounce|ALT_INV_shift\(428) <= NOT \key_debounce|shift\(428);
\key_debounce|ALT_INV_shift\(430) <= NOT \key_debounce|shift\(430);
\key_debounce|ALT_INV_shift\(408) <= NOT \key_debounce|shift\(408);
\key_debounce|ALT_INV_shift\(410) <= NOT \key_debounce|shift\(410);
\key_debounce|ALT_INV_shift\(412) <= NOT \key_debounce|shift\(412);
\key_debounce|ALT_INV_shift\(414) <= NOT \key_debounce|shift\(414);
\key_debounce|ALT_INV_shift\(416) <= NOT \key_debounce|shift\(416);
\key_debounce|ALT_INV_shift\(418) <= NOT \key_debounce|shift\(418);
\key_debounce|ALT_INV_shift\(346) <= NOT \key_debounce|shift\(346);
\key_debounce|ALT_INV_shift\(348) <= NOT \key_debounce|shift\(348);
\key_debounce|ALT_INV_shift\(350) <= NOT \key_debounce|shift\(350);
\key_debounce|ALT_INV_shift\(352) <= NOT \key_debounce|shift\(352);
\key_debounce|ALT_INV_shift\(354) <= NOT \key_debounce|shift\(354);
\key_debounce|ALT_INV_shift\(406) <= NOT \key_debounce|shift\(406);
\key_debounce|ALT_INV_shift\(334) <= NOT \key_debounce|shift\(334);
\key_debounce|ALT_INV_shift\(336) <= NOT \key_debounce|shift\(336);
\key_debounce|ALT_INV_shift\(338) <= NOT \key_debounce|shift\(338);
\key_debounce|ALT_INV_shift\(340) <= NOT \key_debounce|shift\(340);
\key_debounce|ALT_INV_shift\(342) <= NOT \key_debounce|shift\(342);
\key_debounce|ALT_INV_shift\(344) <= NOT \key_debounce|shift\(344);
\key_debounce|ALT_INV_shift\(136) <= NOT \key_debounce|shift\(136);
\key_debounce|ALT_INV_shift\(138) <= NOT \key_debounce|shift\(138);
\key_debounce|ALT_INV_shift\(140) <= NOT \key_debounce|shift\(140);
\key_debounce|ALT_INV_shift\(142) <= NOT \key_debounce|shift\(142);
\key_debounce|ALT_INV_shift\(144) <= NOT \key_debounce|shift\(144);
\key_debounce|ALT_INV_shift\(146) <= NOT \key_debounce|shift\(146);
\key_debounce|ALT_INV_shift\(148) <= NOT \key_debounce|shift\(148);
\key_debounce|ALT_INV_shift\(150) <= NOT \key_debounce|shift\(150);
\key_debounce|ALT_INV_shift\(152) <= NOT \key_debounce|shift\(152);
\key_debounce|ALT_INV_shift\(154) <= NOT \key_debounce|shift\(154);
\key_debounce|ALT_INV_shift\(156) <= NOT \key_debounce|shift\(156);
\key_debounce|ALT_INV_shift\(122) <= NOT \key_debounce|shift\(122);
\key_debounce|ALT_INV_shift\(124) <= NOT \key_debounce|shift\(124);
\key_debounce|ALT_INV_shift\(126) <= NOT \key_debounce|shift\(126);
\key_debounce|ALT_INV_shift\(128) <= NOT \key_debounce|shift\(128);
\key_debounce|ALT_INV_shift\(130) <= NOT \key_debounce|shift\(130);
\key_debounce|ALT_INV_shift\(132) <= NOT \key_debounce|shift\(132);
\key_debounce|ALT_INV_shift\(110) <= NOT \key_debounce|shift\(110);
\key_debounce|ALT_INV_shift\(112) <= NOT \key_debounce|shift\(112);
\key_debounce|ALT_INV_shift\(114) <= NOT \key_debounce|shift\(114);
\key_debounce|ALT_INV_shift\(116) <= NOT \key_debounce|shift\(116);
\key_debounce|ALT_INV_shift\(118) <= NOT \key_debounce|shift\(118);
\key_debounce|ALT_INV_shift\(120) <= NOT \key_debounce|shift\(120);
\key_debounce|ALT_INV_shift\(102) <= NOT \key_debounce|shift\(102);
\key_debounce|ALT_INV_shift\(104) <= NOT \key_debounce|shift\(104);
\key_debounce|ALT_INV_shift\(106) <= NOT \key_debounce|shift\(106);
\key_debounce|ALT_INV_shift\(108) <= NOT \key_debounce|shift\(108);
\key_debounce|ALT_INV_shift\(134) <= NOT \key_debounce|shift\(134);
\key_debounce|ALT_INV_shift\(243) <= NOT \key_debounce|shift\(243);
\key_debounce|ALT_INV_shift\(247) <= NOT \key_debounce|shift\(247);
\key_debounce|ALT_INV_shift\(267) <= NOT \key_debounce|shift\(267);
\key_debounce|ALT_INV_shift\(275) <= NOT \key_debounce|shift\(275);
\key_debounce|ALT_INV_shift\(283) <= NOT \key_debounce|shift\(283);
\key_debounce|ALT_INV_shift\(291) <= NOT \key_debounce|shift\(291);
\key_debounce|ALT_INV_shift\(295) <= NOT \key_debounce|shift\(295);
\key_debounce|ALT_INV_shift\(299) <= NOT \key_debounce|shift\(299);
\key_debounce|ALT_INV_shift\(303) <= NOT \key_debounce|shift\(303);
\key_debounce|ALT_INV_shift\(307) <= NOT \key_debounce|shift\(307);
\key_debounce|ALT_INV_shift\(311) <= NOT \key_debounce|shift\(311);
\key_debounce|ALT_INV_shift\(315) <= NOT \key_debounce|shift\(315);
\key_debounce|ALT_INV_shift\(219) <= NOT \key_debounce|shift\(219);
\key_debounce|ALT_INV_shift\(223) <= NOT \key_debounce|shift\(223);
\key_debounce|ALT_INV_shift\(227) <= NOT \key_debounce|shift\(227);
\key_debounce|ALT_INV_shift\(231) <= NOT \key_debounce|shift\(231);
\key_debounce|ALT_INV_shift\(235) <= NOT \key_debounce|shift\(235);
\key_debounce|ALT_INV_shift\(239) <= NOT \key_debounce|shift\(239);
\key_debounce|ALT_INV_shift\(195) <= NOT \key_debounce|shift\(195);
\key_debounce|ALT_INV_shift\(199) <= NOT \key_debounce|shift\(199);
\key_debounce|ALT_INV_shift\(203) <= NOT \key_debounce|shift\(203);
\key_debounce|ALT_INV_shift\(207) <= NOT \key_debounce|shift\(207);
\key_debounce|ALT_INV_shift\(211) <= NOT \key_debounce|shift\(211);
\key_debounce|ALT_INV_shift\(215) <= NOT \key_debounce|shift\(215);
\key_debounce|ALT_INV_shift\(171) <= NOT \key_debounce|shift\(171);
\key_debounce|ALT_INV_shift\(175) <= NOT \key_debounce|shift\(175);
\key_debounce|ALT_INV_shift\(179) <= NOT \key_debounce|shift\(179);
\key_debounce|ALT_INV_shift\(183) <= NOT \key_debounce|shift\(183);
\key_debounce|ALT_INV_shift\(187) <= NOT \key_debounce|shift\(187);
\key_debounce|ALT_INV_shift\(191) <= NOT \key_debounce|shift\(191);
\key_debounce|ALT_INV_shift\(147) <= NOT \key_debounce|shift\(147);
\key_debounce|ALT_INV_shift\(151) <= NOT \key_debounce|shift\(151);
\key_debounce|ALT_INV_shift\(155) <= NOT \key_debounce|shift\(155);
\key_debounce|ALT_INV_shift\(159) <= NOT \key_debounce|shift\(159);
\key_debounce|ALT_INV_shift\(163) <= NOT \key_debounce|shift\(163);
\key_debounce|ALT_INV_shift\(167) <= NOT \key_debounce|shift\(167);
\key_debounce|ALT_INV_shift\(431) <= NOT \key_debounce|shift\(431);
\key_debounce|ALT_INV_shift\(435) <= NOT \key_debounce|shift\(435);
\key_debounce|ALT_INV_shift\(439) <= NOT \key_debounce|shift\(439);
\key_debounce|ALT_INV_shift\(451) <= NOT \key_debounce|shift\(451);
\key_debounce|ALT_INV_shift\(455) <= NOT \key_debounce|shift\(455);
\key_debounce|ALT_INV_shift\(459) <= NOT \key_debounce|shift\(459);
\key_debounce|ALT_INV_shift\(463) <= NOT \key_debounce|shift\(463);
\key_debounce|ALT_INV_shift\(467) <= NOT \key_debounce|shift\(467);
\key_debounce|ALT_INV_shift\(471) <= NOT \key_debounce|shift\(471);
\key_debounce|ALT_INV_shift\(483) <= NOT \key_debounce|shift\(483);
\key_debounce|ALT_INV_shift\(487) <= NOT \key_debounce|shift\(487);
\key_debounce|ALT_INV_shift\(495) <= NOT \key_debounce|shift\(495);
\key_debounce|ALT_INV_shift\(407) <= NOT \key_debounce|shift\(407);
\key_debounce|ALT_INV_shift\(411) <= NOT \key_debounce|shift\(411);
\key_debounce|ALT_INV_shift\(415) <= NOT \key_debounce|shift\(415);
\key_debounce|ALT_INV_shift\(419) <= NOT \key_debounce|shift\(419);
\key_debounce|ALT_INV_shift\(423) <= NOT \key_debounce|shift\(423);
\key_debounce|ALT_INV_shift\(427) <= NOT \key_debounce|shift\(427);
\key_debounce|ALT_INV_shift\(367) <= NOT \key_debounce|shift\(367);
\key_debounce|ALT_INV_shift\(371) <= NOT \key_debounce|shift\(371);
\key_debounce|ALT_INV_shift\(375) <= NOT \key_debounce|shift\(375);
\key_debounce|ALT_INV_shift\(387) <= NOT \key_debounce|shift\(387);
\key_debounce|ALT_INV_shift\(395) <= NOT \key_debounce|shift\(395);
\key_debounce|ALT_INV_shift\(403) <= NOT \key_debounce|shift\(403);
\key_debounce|ALT_INV_shift\(343) <= NOT \key_debounce|shift\(343);
\key_debounce|ALT_INV_shift\(347) <= NOT \key_debounce|shift\(347);
\key_debounce|ALT_INV_shift\(351) <= NOT \key_debounce|shift\(351);
\key_debounce|ALT_INV_shift\(355) <= NOT \key_debounce|shift\(355);
\key_debounce|ALT_INV_shift\(359) <= NOT \key_debounce|shift\(359);
\key_debounce|ALT_INV_shift\(363) <= NOT \key_debounce|shift\(363);
\key_debounce|ALT_INV_shift\(319) <= NOT \key_debounce|shift\(319);
\key_debounce|ALT_INV_shift\(323) <= NOT \key_debounce|shift\(323);
\key_debounce|ALT_INV_shift\(327) <= NOT \key_debounce|shift\(327);
\key_debounce|ALT_INV_shift\(331) <= NOT \key_debounce|shift\(331);
\key_debounce|ALT_INV_shift\(335) <= NOT \key_debounce|shift\(335);
\key_debounce|ALT_INV_shift\(339) <= NOT \key_debounce|shift\(339);
\key_debounce|ALT_INV_shift\(103) <= NOT \key_debounce|shift\(103);
\key_debounce|ALT_INV_shift\(107) <= NOT \key_debounce|shift\(107);
\key_debounce|ALT_INV_shift\(111) <= NOT \key_debounce|shift\(111);
\key_debounce|ALT_INV_shift\(115) <= NOT \key_debounce|shift\(115);
\key_debounce|ALT_INV_shift\(119) <= NOT \key_debounce|shift\(119);
\key_debounce|ALT_INV_shift\(123) <= NOT \key_debounce|shift\(123);
\key_debounce|ALT_INV_shift\(127) <= NOT \key_debounce|shift\(127);
\key_debounce|ALT_INV_shift\(131) <= NOT \key_debounce|shift\(131);
\key_debounce|ALT_INV_shift\(135) <= NOT \key_debounce|shift\(135);
\key_debounce|ALT_INV_shift\(139) <= NOT \key_debounce|shift\(139);
\key_debounce|ALT_INV_shift\(143) <= NOT \key_debounce|shift\(143);
\key_debounce|ALT_INV_shift\(67) <= NOT \key_debounce|shift\(67);
\key_debounce|ALT_INV_shift\(75) <= NOT \key_debounce|shift\(75);
\key_debounce|ALT_INV_shift\(83) <= NOT \key_debounce|shift\(83);
\key_debounce|ALT_INV_shift\(87) <= NOT \key_debounce|shift\(87);
\key_debounce|ALT_INV_shift\(91) <= NOT \key_debounce|shift\(91);
\key_debounce|ALT_INV_shift\(95) <= NOT \key_debounce|shift\(95);
\key_debounce|ALT_INV_shift\(27) <= NOT \key_debounce|shift\(27);
\key_debounce|ALT_INV_shift\(35) <= NOT \key_debounce|shift\(35);
\key_debounce|ALT_INV_shift\(43) <= NOT \key_debounce|shift\(43);
\key_debounce|ALT_INV_shift\(51) <= NOT \key_debounce|shift\(51);
\key_debounce|ALT_INV_shift\(59) <= NOT \key_debounce|shift\(59);
\key_debounce|ALT_INV_shift\(251) <= NOT \key_debounce|shift\(251);
\key_debounce|ALT_INV_shift\(1) <= NOT \key_debounce|shift\(1);
\key_debounce|ALT_INV_shift\(443) <= NOT \key_debounce|shift\(443);
\key_debounce|ALT_INV_shift\(475) <= NOT \key_debounce|shift\(475);
\key_debounce|ALT_INV_shift\(491) <= NOT \key_debounce|shift\(491);
\key_debounce|ALT_INV_shift\(99) <= NOT \key_debounce|shift\(99);
\key_debounce|ALT_INV_shift\(264) <= NOT \key_debounce|shift\(264);
\key_debounce|ALT_INV_shift\(266) <= NOT \key_debounce|shift\(266);
\key_debounce|ALT_INV_shift\(268) <= NOT \key_debounce|shift\(268);
\key_debounce|ALT_INV_shift\(270) <= NOT \key_debounce|shift\(270);
\key_debounce|ALT_INV_shift\(272) <= NOT \key_debounce|shift\(272);
\key_debounce|ALT_INV_shift\(274) <= NOT \key_debounce|shift\(274);
\key_debounce|ALT_INV_shift\(276) <= NOT \key_debounce|shift\(276);
\key_debounce|ALT_INV_shift\(278) <= NOT \key_debounce|shift\(278);
\key_debounce|ALT_INV_shift\(280) <= NOT \key_debounce|shift\(280);
\key_debounce|ALT_INV_shift\(282) <= NOT \key_debounce|shift\(282);
\key_debounce|ALT_INV_shift\(284) <= NOT \key_debounce|shift\(284);
\key_debounce|ALT_INV_shift\(286) <= NOT \key_debounce|shift\(286);
\key_debounce|ALT_INV_shift\(100) <= NOT \key_debounce|shift\(100);
\key_debounce|ALT_INV_shift\(252) <= NOT \key_debounce|shift\(252);
\key_debounce|ALT_INV_shift\(256) <= NOT \key_debounce|shift\(256);
\key_debounce|ALT_INV_shift\(258) <= NOT \key_debounce|shift\(258);
\key_debounce|ALT_INV_shift\(260) <= NOT \key_debounce|shift\(260);
\key_debounce|ALT_INV_shift\(262) <= NOT \key_debounce|shift\(262);
\key_debounce|ALT_INV_shift\(88) <= NOT \key_debounce|shift\(88);
\key_debounce|ALT_INV_shift\(90) <= NOT \key_debounce|shift\(90);
\key_debounce|ALT_INV_shift\(92) <= NOT \key_debounce|shift\(92);
\key_debounce|ALT_INV_shift\(94) <= NOT \key_debounce|shift\(94);
\key_debounce|ALT_INV_shift\(96) <= NOT \key_debounce|shift\(96);
\key_debounce|ALT_INV_shift\(98) <= NOT \key_debounce|shift\(98);
\key_debounce|ALT_INV_shift\(76) <= NOT \key_debounce|shift\(76);
\key_debounce|ALT_INV_shift\(78) <= NOT \key_debounce|shift\(78);
\key_debounce|ALT_INV_shift\(80) <= NOT \key_debounce|shift\(80);
\key_debounce|ALT_INV_shift\(82) <= NOT \key_debounce|shift\(82);
\key_debounce|ALT_INV_shift\(84) <= NOT \key_debounce|shift\(84);
\key_debounce|ALT_INV_shift\(86) <= NOT \key_debounce|shift\(86);
\key_debounce|ALT_INV_shift\(64) <= NOT \key_debounce|shift\(64);
\key_debounce|ALT_INV_shift\(66) <= NOT \key_debounce|shift\(66);
\key_debounce|ALT_INV_shift\(68) <= NOT \key_debounce|shift\(68);
\key_debounce|ALT_INV_shift\(70) <= NOT \key_debounce|shift\(70);
\key_debounce|ALT_INV_shift\(72) <= NOT \key_debounce|shift\(72);
\key_debounce|ALT_INV_shift\(74) <= NOT \key_debounce|shift\(74);
\key_debounce|ALT_INV_shift\(452) <= NOT \key_debounce|shift\(452);
\key_debounce|ALT_INV_shift\(454) <= NOT \key_debounce|shift\(454);
\key_debounce|ALT_INV_shift\(456) <= NOT \key_debounce|shift\(456);
\key_debounce|ALT_INV_shift\(476) <= NOT \key_debounce|shift\(476);
\key_debounce|ALT_INV_shift\(478) <= NOT \key_debounce|shift\(478);
\key_debounce|ALT_INV_shift\(480) <= NOT \key_debounce|shift\(480);
\key_debounce|ALT_INV_shift\(492) <= NOT \key_debounce|shift\(492);
\key_debounce|ALT_INV_shift\(494) <= NOT \key_debounce|shift\(494);
\key_debounce|ALT_INV_shift\(499) <= NOT \key_debounce|shift\(499);
\key_debounce|ALT_INV_shift\(2) <= NOT \key_debounce|shift\(2);
\key_debounce|ALT_INV_shift\(5) <= NOT \key_debounce|shift\(5);
\key_debounce|ALT_INV_shift\(442) <= NOT \key_debounce|shift\(442);
\key_debounce|ALT_INV_shift\(400) <= NOT \key_debounce|shift\(400);
\key_debounce|ALT_INV_shift\(402) <= NOT \key_debounce|shift\(402);
\key_debounce|ALT_INV_shift\(404) <= NOT \key_debounce|shift\(404);
\key_debounce|ALT_INV_shift\(446) <= NOT \key_debounce|shift\(446);
\key_debounce|ALT_INV_shift\(448) <= NOT \key_debounce|shift\(448);
\key_debounce|ALT_INV_shift\(450) <= NOT \key_debounce|shift\(450);
\key_debounce|ALT_INV_shift\(388) <= NOT \key_debounce|shift\(388);
\key_debounce|ALT_INV_shift\(390) <= NOT \key_debounce|shift\(390);
\key_debounce|ALT_INV_shift\(392) <= NOT \key_debounce|shift\(392);
\key_debounce|ALT_INV_shift\(394) <= NOT \key_debounce|shift\(394);
\key_debounce|ALT_INV_shift\(396) <= NOT \key_debounce|shift\(396);
\key_debounce|ALT_INV_shift\(398) <= NOT \key_debounce|shift\(398);
\key_debounce|ALT_INV_shift\(300) <= NOT \key_debounce|shift\(300);
\key_debounce|ALT_INV_shift\(302) <= NOT \key_debounce|shift\(302);
\key_debounce|ALT_INV_shift\(304) <= NOT \key_debounce|shift\(304);
\key_debounce|ALT_INV_shift\(382) <= NOT \key_debounce|shift\(382);
\key_debounce|ALT_INV_shift\(384) <= NOT \key_debounce|shift\(384);
\key_debounce|ALT_INV_shift\(386) <= NOT \key_debounce|shift\(386);
\key_debounce|ALT_INV_shift\(288) <= NOT \key_debounce|shift\(288);
\key_debounce|ALT_INV_shift\(290) <= NOT \key_debounce|shift\(290);
\key_debounce|ALT_INV_shift\(292) <= NOT \key_debounce|shift\(292);
\key_debounce|ALT_INV_shift\(294) <= NOT \key_debounce|shift\(294);
\key_debounce|ALT_INV_shift\(296) <= NOT \key_debounce|shift\(296);
\key_debounce|ALT_INV_shift\(298) <= NOT \key_debounce|shift\(298);
\key_debounce|ALT_INV_shift\(42) <= NOT \key_debounce|shift\(42);
\key_debounce|ALT_INV_shift\(44) <= NOT \key_debounce|shift\(44);
\key_debounce|ALT_INV_shift\(46) <= NOT \key_debounce|shift\(46);
\key_debounce|ALT_INV_shift\(48) <= NOT \key_debounce|shift\(48);
\key_debounce|ALT_INV_shift\(50) <= NOT \key_debounce|shift\(50);
\key_debounce|ALT_INV_shift\(52) <= NOT \key_debounce|shift\(52);
\key_debounce|ALT_INV_shift\(54) <= NOT \key_debounce|shift\(54);
\key_debounce|ALT_INV_shift\(56) <= NOT \key_debounce|shift\(56);
\key_debounce|ALT_INV_shift\(58) <= NOT \key_debounce|shift\(58);
\key_debounce|ALT_INV_shift\(60) <= NOT \key_debounce|shift\(60);
\key_debounce|ALT_INV_shift\(62) <= NOT \key_debounce|shift\(62);
\key_debounce|ALT_INV_shift\(28) <= NOT \key_debounce|shift\(28);
\key_debounce|ALT_INV_shift\(30) <= NOT \key_debounce|shift\(30);
\key_debounce|ALT_INV_shift\(32) <= NOT \key_debounce|shift\(32);
\key_debounce|ALT_INV_shift\(34) <= NOT \key_debounce|shift\(34);
\key_debounce|ALT_INV_shift\(36) <= NOT \key_debounce|shift\(36);
\key_debounce|ALT_INV_shift\(38) <= NOT \key_debounce|shift\(38);
\key_debounce|ALT_INV_shift\(16) <= NOT \key_debounce|shift\(16);
\key_debounce|ALT_INV_shift\(18) <= NOT \key_debounce|shift\(18);
\key_debounce|ALT_INV_shift\(20) <= NOT \key_debounce|shift\(20);
\key_debounce|ALT_INV_shift\(22) <= NOT \key_debounce|shift\(22);
\key_debounce|ALT_INV_shift\(24) <= NOT \key_debounce|shift\(24);
\key_debounce|ALT_INV_shift\(26) <= NOT \key_debounce|shift\(26);
\key_debounce|ALT_INV_shift\(8) <= NOT \key_debounce|shift\(8);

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

-- Location: FF_X82_Y12_N2
\key_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(0));

-- Location: MLABCELL_X82_Y12_N42
\key_debounce|shift[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[1]~feeder_combout\ = \key_debounce|shift\(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(0),
	combout => \key_debounce|shift[1]~feeder_combout\);

-- Location: MLABCELL_X82_Y14_N6
\key_debounce|init_state~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|init_state~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \key_debounce|init_state~feeder_combout\);

-- Location: FF_X82_Y14_N8
\key_debounce|init_state\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|init_state~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|init_state~q\);

-- Location: FF_X82_Y12_N44
\key_debounce|shift[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[1]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(1));

-- Location: MLABCELL_X87_Y15_N12
\key_debounce|shift[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[2]~feeder_combout\ = \key_debounce|shift\(1)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(1),
	combout => \key_debounce|shift[2]~feeder_combout\);

-- Location: FF_X87_Y15_N14
\key_debounce|shift[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[2]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(2));

-- Location: MLABCELL_X84_Y17_N30
\key_debounce|shift[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[3]~feeder_combout\ = \key_debounce|shift\(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(2),
	combout => \key_debounce|shift[3]~feeder_combout\);

-- Location: FF_X84_Y17_N32
\key_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[3]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(3));

-- Location: MLABCELL_X84_Y17_N0
\key_debounce|shift[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[4]~feeder_combout\ = \key_debounce|shift\(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(3),
	combout => \key_debounce|shift[4]~feeder_combout\);

-- Location: FF_X84_Y17_N2
\key_debounce|shift[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[4]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(4));

-- Location: MLABCELL_X87_Y15_N6
\key_debounce|shift[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[5]~feeder_combout\ = \key_debounce|shift\(4)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(4),
	combout => \key_debounce|shift[5]~feeder_combout\);

-- Location: FF_X87_Y15_N8
\key_debounce|shift[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[5]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(5));

-- Location: LABCELL_X85_Y15_N0
\key_debounce|shift[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[6]~feeder_combout\ = \key_debounce|shift\(5)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(5),
	combout => \key_debounce|shift[6]~feeder_combout\);

-- Location: FF_X85_Y15_N2
\key_debounce|shift[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[6]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(6));

-- Location: LABCELL_X85_Y15_N3
\key_debounce|shift[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[7]~feeder_combout\ = \key_debounce|shift\(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(6),
	combout => \key_debounce|shift[7]~feeder_combout\);

-- Location: FF_X85_Y15_N5
\key_debounce|shift[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[7]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(7));

-- Location: LABCELL_X81_Y12_N45
\key_debounce|shift[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[8]~feeder_combout\ = \key_debounce|shift\(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(7),
	combout => \key_debounce|shift[8]~feeder_combout\);

-- Location: FF_X81_Y12_N47
\key_debounce|shift[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[8]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(8));

-- Location: LABCELL_X80_Y12_N3
\key_debounce|shift[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[9]~feeder_combout\ = ( \key_debounce|shift\(8) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(8),
	combout => \key_debounce|shift[9]~feeder_combout\);

-- Location: FF_X80_Y12_N5
\key_debounce|shift[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[9]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(9));

-- Location: MLABCELL_X82_Y12_N24
\key_debounce|shift[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[10]~feeder_combout\ = ( \key_debounce|shift\(9) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(9),
	combout => \key_debounce|shift[10]~feeder_combout\);

-- Location: FF_X82_Y12_N26
\key_debounce|shift[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[10]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(10));

-- Location: LABCELL_X81_Y12_N33
\key_debounce|shift[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[11]~feeder_combout\ = \key_debounce|shift\(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(10),
	combout => \key_debounce|shift[11]~feeder_combout\);

-- Location: FF_X81_Y12_N35
\key_debounce|shift[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[11]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(11));

-- Location: MLABCELL_X82_Y12_N48
\key_debounce|shift[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[12]~feeder_combout\ = \key_debounce|shift\(11)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(11),
	combout => \key_debounce|shift[12]~feeder_combout\);

-- Location: FF_X82_Y12_N50
\key_debounce|shift[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[12]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(12));

-- Location: MLABCELL_X82_Y12_N51
\key_debounce|shift[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[13]~feeder_combout\ = \key_debounce|shift\(12)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(12),
	combout => \key_debounce|shift[13]~feeder_combout\);

-- Location: FF_X82_Y12_N53
\key_debounce|shift[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[13]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(13));

-- Location: MLABCELL_X82_Y12_N45
\key_debounce|shift[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[14]~feeder_combout\ = \key_debounce|shift\(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(13),
	combout => \key_debounce|shift[14]~feeder_combout\);

-- Location: FF_X82_Y12_N47
\key_debounce|shift[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[14]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(14));

-- Location: LABCELL_X80_Y12_N33
\key_debounce|shift[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[15]~feeder_combout\ = ( \key_debounce|shift\(14) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(14),
	combout => \key_debounce|shift[15]~feeder_combout\);

-- Location: FF_X80_Y12_N35
\key_debounce|shift[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[15]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(15));

-- Location: LABCELL_X80_Y12_N54
\key_debounce|shift[16]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[16]~feeder_combout\ = \key_debounce|shift\(15)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(15),
	combout => \key_debounce|shift[16]~feeder_combout\);

-- Location: FF_X80_Y12_N56
\key_debounce|shift[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[16]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(16));

-- Location: LABCELL_X80_Y12_N0
\key_debounce|shift[17]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[17]~feeder_combout\ = \key_debounce|shift\(16)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(16),
	combout => \key_debounce|shift[17]~feeder_combout\);

-- Location: FF_X80_Y12_N2
\key_debounce|shift[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[17]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(17));

-- Location: LABCELL_X80_Y12_N57
\key_debounce|shift[18]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[18]~feeder_combout\ = ( \key_debounce|shift\(17) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(17),
	combout => \key_debounce|shift[18]~feeder_combout\);

-- Location: FF_X80_Y12_N59
\key_debounce|shift[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[18]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(18));

-- Location: LABCELL_X79_Y10_N0
\key_debounce|shift[19]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[19]~feeder_combout\ = ( \key_debounce|shift\(18) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(18),
	combout => \key_debounce|shift[19]~feeder_combout\);

-- Location: FF_X79_Y10_N2
\key_debounce|shift[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[19]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(19));

-- Location: LABCELL_X80_Y12_N51
\key_debounce|shift[20]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[20]~feeder_combout\ = \key_debounce|shift\(19)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(19),
	combout => \key_debounce|shift[20]~feeder_combout\);

-- Location: FF_X80_Y12_N53
\key_debounce|shift[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[20]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(20));

-- Location: LABCELL_X80_Y12_N39
\key_debounce|shift[21]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[21]~feeder_combout\ = \key_debounce|shift\(20)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(20),
	combout => \key_debounce|shift[21]~feeder_combout\);

-- Location: FF_X80_Y12_N41
\key_debounce|shift[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[21]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(21));

-- Location: LABCELL_X80_Y12_N48
\key_debounce|shift[22]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[22]~feeder_combout\ = \key_debounce|shift\(21)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(21),
	combout => \key_debounce|shift[22]~feeder_combout\);

-- Location: FF_X80_Y12_N50
\key_debounce|shift[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[22]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(22));

-- Location: LABCELL_X80_Y12_N9
\key_debounce|shift[23]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[23]~feeder_combout\ = \key_debounce|shift\(22)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(22),
	combout => \key_debounce|shift[23]~feeder_combout\);

-- Location: FF_X80_Y12_N11
\key_debounce|shift[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[23]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(23));

-- Location: LABCELL_X80_Y12_N30
\key_debounce|shift[24]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[24]~feeder_combout\ = \key_debounce|shift\(23)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(23),
	combout => \key_debounce|shift[24]~feeder_combout\);

-- Location: FF_X80_Y12_N32
\key_debounce|shift[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[24]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(24));

-- Location: LABCELL_X80_Y12_N42
\key_debounce|shift[25]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[25]~feeder_combout\ = \key_debounce|shift\(24)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(24),
	combout => \key_debounce|shift[25]~feeder_combout\);

-- Location: FF_X80_Y12_N44
\key_debounce|shift[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[25]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(25));

-- Location: LABCELL_X80_Y12_N45
\key_debounce|shift[26]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[26]~feeder_combout\ = \key_debounce|shift\(25)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(25),
	combout => \key_debounce|shift[26]~feeder_combout\);

-- Location: FF_X80_Y12_N47
\key_debounce|shift[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[26]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(26));

-- Location: MLABCELL_X84_Y10_N48
\key_debounce|shift[27]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[27]~feeder_combout\ = ( \key_debounce|shift\(26) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(26),
	combout => \key_debounce|shift[27]~feeder_combout\);

-- Location: FF_X84_Y10_N50
\key_debounce|shift[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[27]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(27));

-- Location: LABCELL_X80_Y10_N24
\key_debounce|shift[28]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[28]~feeder_combout\ = \key_debounce|shift\(27)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(27),
	combout => \key_debounce|shift[28]~feeder_combout\);

-- Location: FF_X80_Y10_N26
\key_debounce|shift[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[28]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(28));

-- Location: LABCELL_X80_Y10_N3
\key_debounce|shift[29]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[29]~feeder_combout\ = \key_debounce|shift\(28)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(28),
	combout => \key_debounce|shift[29]~feeder_combout\);

-- Location: FF_X80_Y10_N5
\key_debounce|shift[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[29]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(29));

-- Location: LABCELL_X80_Y10_N18
\key_debounce|shift[30]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[30]~feeder_combout\ = \key_debounce|shift\(29)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(29),
	combout => \key_debounce|shift[30]~feeder_combout\);

-- Location: FF_X80_Y10_N20
\key_debounce|shift[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[30]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(30));

-- Location: LABCELL_X80_Y10_N30
\key_debounce|shift[31]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[31]~feeder_combout\ = \key_debounce|shift\(30)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(30),
	combout => \key_debounce|shift[31]~feeder_combout\);

-- Location: FF_X80_Y10_N32
\key_debounce|shift[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[31]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(31));

-- Location: LABCELL_X80_Y10_N45
\key_debounce|shift[32]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[32]~feeder_combout\ = \key_debounce|shift\(31)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(31),
	combout => \key_debounce|shift[32]~feeder_combout\);

-- Location: FF_X80_Y10_N47
\key_debounce|shift[32]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[32]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(32));

-- Location: LABCELL_X80_Y10_N0
\key_debounce|shift[33]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[33]~feeder_combout\ = \key_debounce|shift\(32)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(32),
	combout => \key_debounce|shift[33]~feeder_combout\);

-- Location: FF_X80_Y10_N2
\key_debounce|shift[33]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[33]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(33));

-- Location: LABCELL_X80_Y10_N21
\key_debounce|shift[34]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[34]~feeder_combout\ = \key_debounce|shift\(33)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(33),
	combout => \key_debounce|shift[34]~feeder_combout\);

-- Location: FF_X80_Y10_N23
\key_debounce|shift[34]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[34]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(34));

-- Location: MLABCELL_X84_Y10_N27
\key_debounce|shift[35]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[35]~feeder_combout\ = ( \key_debounce|shift\(34) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(34),
	combout => \key_debounce|shift[35]~feeder_combout\);

-- Location: FF_X84_Y10_N29
\key_debounce|shift[35]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[35]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(35));

-- Location: LABCELL_X80_Y10_N42
\key_debounce|shift[36]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[36]~feeder_combout\ = \key_debounce|shift\(35)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(35),
	combout => \key_debounce|shift[36]~feeder_combout\);

-- Location: FF_X80_Y10_N44
\key_debounce|shift[36]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[36]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(36));

-- Location: LABCELL_X80_Y10_N27
\key_debounce|shift[37]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[37]~feeder_combout\ = \key_debounce|shift\(36)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(36),
	combout => \key_debounce|shift[37]~feeder_combout\);

-- Location: FF_X80_Y10_N29
\key_debounce|shift[37]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[37]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(37));

-- Location: LABCELL_X80_Y10_N39
\key_debounce|shift[38]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[38]~feeder_combout\ = \key_debounce|shift\(37)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(37),
	combout => \key_debounce|shift[38]~feeder_combout\);

-- Location: FF_X80_Y10_N41
\key_debounce|shift[38]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[38]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(38));

-- Location: LABCELL_X80_Y12_N6
\key_debounce|shift[39]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[39]~feeder_combout\ = \key_debounce|shift\(38)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(38),
	combout => \key_debounce|shift[39]~feeder_combout\);

-- Location: FF_X80_Y12_N8
\key_debounce|shift[39]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[39]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(39));

-- Location: MLABCELL_X82_Y12_N9
\key_debounce|shift[40]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[40]~feeder_combout\ = ( \key_debounce|shift\(39) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(39),
	combout => \key_debounce|shift[40]~feeder_combout\);

-- Location: FF_X82_Y12_N11
\key_debounce|shift[40]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[40]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(40));

-- Location: LABCELL_X80_Y12_N36
\key_debounce|shift[41]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[41]~feeder_combout\ = \key_debounce|shift\(40)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(40),
	combout => \key_debounce|shift[41]~feeder_combout\);

-- Location: FF_X80_Y12_N38
\key_debounce|shift[41]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[41]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(41));

-- Location: LABCELL_X80_Y10_N36
\key_debounce|shift[42]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[42]~feeder_combout\ = \key_debounce|shift\(41)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(41),
	combout => \key_debounce|shift[42]~feeder_combout\);

-- Location: FF_X80_Y10_N38
\key_debounce|shift[42]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[42]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(42));

-- Location: LABCELL_X83_Y10_N27
\key_debounce|shift[43]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[43]~feeder_combout\ = \key_debounce|shift\(42)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(42),
	combout => \key_debounce|shift[43]~feeder_combout\);

-- Location: FF_X83_Y10_N29
\key_debounce|shift[43]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[43]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(43));

-- Location: LABCELL_X83_Y10_N18
\key_debounce|shift[44]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[44]~feeder_combout\ = \key_debounce|shift\(43)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(43),
	combout => \key_debounce|shift[44]~feeder_combout\);

-- Location: FF_X83_Y10_N20
\key_debounce|shift[44]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[44]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(44));

-- Location: LABCELL_X83_Y10_N21
\key_debounce|shift[45]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[45]~feeder_combout\ = \key_debounce|shift\(44)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(44),
	combout => \key_debounce|shift[45]~feeder_combout\);

-- Location: FF_X83_Y10_N23
\key_debounce|shift[45]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[45]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(45));

-- Location: LABCELL_X83_Y10_N15
\key_debounce|shift[46]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[46]~feeder_combout\ = \key_debounce|shift\(45)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(45),
	combout => \key_debounce|shift[46]~feeder_combout\);

-- Location: FF_X83_Y10_N17
\key_debounce|shift[46]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[46]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(46));

-- Location: LABCELL_X83_Y10_N3
\key_debounce|shift[47]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[47]~feeder_combout\ = \key_debounce|shift\(46)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(46),
	combout => \key_debounce|shift[47]~feeder_combout\);

-- Location: FF_X83_Y10_N5
\key_debounce|shift[47]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[47]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(47));

-- Location: LABCELL_X83_Y10_N12
\key_debounce|shift[48]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[48]~feeder_combout\ = \key_debounce|shift\(47)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(47),
	combout => \key_debounce|shift[48]~feeder_combout\);

-- Location: FF_X83_Y10_N14
\key_debounce|shift[48]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[48]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(48));

-- Location: LABCELL_X83_Y10_N9
\key_debounce|shift[49]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[49]~feeder_combout\ = \key_debounce|shift\(48)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(48),
	combout => \key_debounce|shift[49]~feeder_combout\);

-- Location: FF_X83_Y10_N11
\key_debounce|shift[49]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[49]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(49));

-- Location: LABCELL_X83_Y10_N6
\key_debounce|shift[50]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[50]~feeder_combout\ = \key_debounce|shift\(49)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(49),
	combout => \key_debounce|shift[50]~feeder_combout\);

-- Location: FF_X83_Y10_N8
\key_debounce|shift[50]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[50]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(50));

-- Location: LABCELL_X83_Y10_N24
\key_debounce|shift[51]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[51]~feeder_combout\ = \key_debounce|shift\(50)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(50),
	combout => \key_debounce|shift[51]~feeder_combout\);

-- Location: FF_X83_Y10_N26
\key_debounce|shift[51]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[51]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(51));

-- Location: MLABCELL_X84_Y10_N45
\key_debounce|shift[52]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[52]~feeder_combout\ = ( \key_debounce|shift\(51) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(51),
	combout => \key_debounce|shift[52]~feeder_combout\);

-- Location: FF_X84_Y10_N47
\key_debounce|shift[52]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[52]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(52));

-- Location: MLABCELL_X84_Y10_N9
\key_debounce|shift[53]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[53]~feeder_combout\ = \key_debounce|shift\(52)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(52),
	combout => \key_debounce|shift[53]~feeder_combout\);

-- Location: FF_X84_Y10_N11
\key_debounce|shift[53]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[53]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(53));

-- Location: MLABCELL_X84_Y10_N36
\key_debounce|shift[54]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[54]~feeder_combout\ = ( \key_debounce|shift\(53) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(53),
	combout => \key_debounce|shift[54]~feeder_combout\);

-- Location: FF_X84_Y10_N38
\key_debounce|shift[54]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[54]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(54));

-- Location: LABCELL_X83_Y10_N0
\key_debounce|shift[55]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[55]~feeder_combout\ = \key_debounce|shift\(54)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(54),
	combout => \key_debounce|shift[55]~feeder_combout\);

-- Location: FF_X83_Y10_N2
\key_debounce|shift[55]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[55]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(55));

-- Location: MLABCELL_X84_Y10_N33
\key_debounce|shift[56]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[56]~feeder_combout\ = ( \key_debounce|shift\(55) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(55),
	combout => \key_debounce|shift[56]~feeder_combout\);

-- Location: FF_X84_Y10_N35
\key_debounce|shift[56]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[56]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(56));

-- Location: MLABCELL_X84_Y10_N6
\key_debounce|shift[57]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[57]~feeder_combout\ = \key_debounce|shift\(56)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(56),
	combout => \key_debounce|shift[57]~feeder_combout\);

-- Location: FF_X84_Y10_N8
\key_debounce|shift[57]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[57]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(57));

-- Location: MLABCELL_X84_Y10_N42
\key_debounce|shift[58]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[58]~feeder_combout\ = \key_debounce|shift\(57)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(57),
	combout => \key_debounce|shift[58]~feeder_combout\);

-- Location: FF_X84_Y10_N44
\key_debounce|shift[58]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[58]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(58));

-- Location: MLABCELL_X84_Y10_N24
\key_debounce|shift[59]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[59]~feeder_combout\ = \key_debounce|shift\(58)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(58),
	combout => \key_debounce|shift[59]~feeder_combout\);

-- Location: FF_X84_Y10_N26
\key_debounce|shift[59]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[59]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(59));

-- Location: MLABCELL_X84_Y10_N39
\key_debounce|shift[60]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[60]~feeder_combout\ = \key_debounce|shift\(59)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(59),
	combout => \key_debounce|shift[60]~feeder_combout\);

-- Location: FF_X84_Y10_N41
\key_debounce|shift[60]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[60]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(60));

-- Location: MLABCELL_X84_Y10_N3
\key_debounce|shift[61]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[61]~feeder_combout\ = \key_debounce|shift\(60)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(60),
	combout => \key_debounce|shift[61]~feeder_combout\);

-- Location: FF_X84_Y10_N5
\key_debounce|shift[61]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[61]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(61));

-- Location: MLABCELL_X84_Y10_N30
\key_debounce|shift[62]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[62]~feeder_combout\ = ( \key_debounce|shift\(61) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(61),
	combout => \key_debounce|shift[62]~feeder_combout\);

-- Location: FF_X84_Y10_N32
\key_debounce|shift[62]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[62]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(62));

-- Location: MLABCELL_X84_Y10_N54
\key_debounce|is_LOW~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~24_combout\ = ( !\key_debounce|shift\(52) & ( !\key_debounce|shift\(62) & ( (!\key_debounce|shift\(56) & (!\key_debounce|shift\(60) & (!\key_debounce|shift\(54) & !\key_debounce|shift\(58)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(56),
	datab => \key_debounce|ALT_INV_shift\(60),
	datac => \key_debounce|ALT_INV_shift\(54),
	datad => \key_debounce|ALT_INV_shift\(58),
	datae => \key_debounce|ALT_INV_shift\(52),
	dataf => \key_debounce|ALT_INV_shift\(62),
	combout => \key_debounce|is_LOW~24_combout\);

-- Location: LABCELL_X80_Y10_N48
\key_debounce|is_LOW~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~23_combout\ = ( !\key_debounce|shift\(34) & ( !\key_debounce|shift\(38) & ( (!\key_debounce|shift\(30) & (!\key_debounce|shift\(32) & (!\key_debounce|shift\(28) & !\key_debounce|shift\(36)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(30),
	datab => \key_debounce|ALT_INV_shift\(32),
	datac => \key_debounce|ALT_INV_shift\(28),
	datad => \key_debounce|ALT_INV_shift\(36),
	datae => \key_debounce|ALT_INV_shift\(34),
	dataf => \key_debounce|ALT_INV_shift\(38),
	combout => \key_debounce|is_LOW~23_combout\);

-- Location: LABCELL_X80_Y12_N24
\key_debounce|is_LOW~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~22_combout\ = ( !\key_debounce|shift\(16) & ( !\key_debounce|shift\(20) & ( (!\key_debounce|shift\(22) & (!\key_debounce|shift\(26) & (!\key_debounce|shift\(24) & !\key_debounce|shift\(18)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(22),
	datab => \key_debounce|ALT_INV_shift\(26),
	datac => \key_debounce|ALT_INV_shift\(24),
	datad => \key_debounce|ALT_INV_shift\(18),
	datae => \key_debounce|ALT_INV_shift\(16),
	dataf => \key_debounce|ALT_INV_shift\(20),
	combout => \key_debounce|is_LOW~22_combout\);

-- Location: LABCELL_X83_Y10_N51
\key_debounce|is_LOW~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~25_combout\ = ( !\key_debounce|shift\(50) & ( (!\key_debounce|shift\(46) & (!\key_debounce|shift\(48) & (!\key_debounce|shift\(42) & !\key_debounce|shift\(44)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(46),
	datab => \key_debounce|ALT_INV_shift\(48),
	datac => \key_debounce|ALT_INV_shift\(42),
	datad => \key_debounce|ALT_INV_shift\(44),
	dataf => \key_debounce|ALT_INV_shift\(50),
	combout => \key_debounce|is_LOW~25_combout\);

-- Location: MLABCELL_X82_Y12_N6
\key_debounce|is_LOW~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~21_combout\ = ( !\key_debounce|shift\(8) & ( (!\key_debounce|shift\(12) & (!\key_debounce|shift\(14) & !\key_debounce|shift\(10))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(12),
	datab => \key_debounce|ALT_INV_shift\(14),
	datac => \key_debounce|ALT_INV_shift\(10),
	dataf => \key_debounce|ALT_INV_shift\(8),
	combout => \key_debounce|is_LOW~21_combout\);

-- Location: MLABCELL_X82_Y12_N18
\key_debounce|is_LOW~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~26_combout\ = ( \key_debounce|is_LOW~25_combout\ & ( \key_debounce|is_LOW~21_combout\ & ( (\key_debounce|is_LOW~24_combout\ & (\key_debounce|is_LOW~23_combout\ & (\key_debounce|is_LOW~22_combout\ & !\key_debounce|shift\(40)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~24_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~23_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~22_combout\,
	datad => \key_debounce|ALT_INV_shift\(40),
	datae => \key_debounce|ALT_INV_is_LOW~25_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~21_combout\,
	combout => \key_debounce|is_LOW~26_combout\);

-- Location: LABCELL_X80_Y10_N33
\key_debounce|shift[63]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[63]~feeder_combout\ = ( \key_debounce|shift\(62) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(62),
	combout => \key_debounce|shift[63]~feeder_combout\);

-- Location: FF_X80_Y10_N35
\key_debounce|shift[63]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[63]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(63));

-- Location: LABCELL_X79_Y11_N27
\key_debounce|shift[64]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[64]~feeder_combout\ = \key_debounce|shift\(63)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(63),
	combout => \key_debounce|shift[64]~feeder_combout\);

-- Location: FF_X79_Y11_N29
\key_debounce|shift[64]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[64]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(64));

-- Location: MLABCELL_X84_Y10_N0
\key_debounce|shift[65]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[65]~feeder_combout\ = ( \key_debounce|shift\(64) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(64),
	combout => \key_debounce|shift[65]~feeder_combout\);

-- Location: FF_X84_Y10_N2
\key_debounce|shift[65]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[65]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(65));

-- Location: LABCELL_X79_Y11_N6
\key_debounce|shift[66]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[66]~feeder_combout\ = \key_debounce|shift\(65)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(65),
	combout => \key_debounce|shift[66]~feeder_combout\);

-- Location: FF_X79_Y11_N8
\key_debounce|shift[66]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[66]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(66));

-- Location: LABCELL_X79_Y11_N18
\key_debounce|shift[67]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[67]~feeder_combout\ = \key_debounce|shift\(66)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(66),
	combout => \key_debounce|shift[67]~feeder_combout\);

-- Location: FF_X79_Y11_N20
\key_debounce|shift[67]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[67]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(67));

-- Location: LABCELL_X79_Y11_N12
\key_debounce|shift[68]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[68]~feeder_combout\ = \key_debounce|shift\(67)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(67),
	combout => \key_debounce|shift[68]~feeder_combout\);

-- Location: FF_X79_Y11_N14
\key_debounce|shift[68]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[68]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(68));

-- Location: LABCELL_X83_Y11_N51
\key_debounce|shift[69]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[69]~feeder_combout\ = ( \key_debounce|shift\(68) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(68),
	combout => \key_debounce|shift[69]~feeder_combout\);

-- Location: FF_X83_Y11_N53
\key_debounce|shift[69]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[69]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(69));

-- Location: LABCELL_X79_Y11_N21
\key_debounce|shift[70]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[70]~feeder_combout\ = \key_debounce|shift\(69)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(69),
	combout => \key_debounce|shift[70]~feeder_combout\);

-- Location: FF_X79_Y11_N23
\key_debounce|shift[70]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[70]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(70));

-- Location: LABCELL_X79_Y11_N30
\key_debounce|shift[71]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[71]~feeder_combout\ = \key_debounce|shift\(70)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(70),
	combout => \key_debounce|shift[71]~feeder_combout\);

-- Location: FF_X79_Y11_N32
\key_debounce|shift[71]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[71]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(71));

-- Location: LABCELL_X79_Y11_N15
\key_debounce|shift[72]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[72]~feeder_combout\ = \key_debounce|shift\(71)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(71),
	combout => \key_debounce|shift[72]~feeder_combout\);

-- Location: FF_X79_Y11_N17
\key_debounce|shift[72]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[72]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(72));

-- Location: LABCELL_X83_Y11_N27
\key_debounce|shift[73]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[73]~feeder_combout\ = \key_debounce|shift\(72)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(72),
	combout => \key_debounce|shift[73]~feeder_combout\);

-- Location: FF_X83_Y11_N29
\key_debounce|shift[73]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[73]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(73));

-- Location: LABCELL_X79_Y11_N9
\key_debounce|shift[74]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[74]~feeder_combout\ = \key_debounce|shift\(73)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(73),
	combout => \key_debounce|shift[74]~feeder_combout\);

-- Location: FF_X79_Y11_N11
\key_debounce|shift[74]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[74]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(74));

-- Location: LABCELL_X81_Y11_N24
\key_debounce|shift[75]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[75]~feeder_combout\ = \key_debounce|shift\(74)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(74),
	combout => \key_debounce|shift[75]~feeder_combout\);

-- Location: FF_X81_Y11_N26
\key_debounce|shift[75]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[75]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(75));

-- Location: MLABCELL_X82_Y11_N12
\key_debounce|shift[76]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[76]~feeder_combout\ = \key_debounce|shift\(75)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(75),
	combout => \key_debounce|shift[76]~feeder_combout\);

-- Location: FF_X82_Y11_N14
\key_debounce|shift[76]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[76]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(76));

-- Location: LABCELL_X83_Y11_N33
\key_debounce|shift[77]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[77]~feeder_combout\ = \key_debounce|shift\(76)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(76),
	combout => \key_debounce|shift[77]~feeder_combout\);

-- Location: FF_X83_Y11_N35
\key_debounce|shift[77]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[77]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(77));

-- Location: LABCELL_X83_Y11_N30
\key_debounce|shift[78]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[78]~feeder_combout\ = \key_debounce|shift\(77)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(77),
	combout => \key_debounce|shift[78]~feeder_combout\);

-- Location: FF_X83_Y11_N32
\key_debounce|shift[78]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[78]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(78));

-- Location: LABCELL_X80_Y11_N36
\key_debounce|shift[79]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[79]~feeder_combout\ = \key_debounce|shift\(78)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(78),
	combout => \key_debounce|shift[79]~feeder_combout\);

-- Location: FF_X80_Y11_N38
\key_debounce|shift[79]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[79]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(79));

-- Location: MLABCELL_X82_Y11_N39
\key_debounce|shift[80]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[80]~feeder_combout\ = \key_debounce|shift\(79)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(79),
	combout => \key_debounce|shift[80]~feeder_combout\);

-- Location: FF_X82_Y11_N41
\key_debounce|shift[80]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[80]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(80));

-- Location: MLABCELL_X82_Y11_N36
\key_debounce|shift[81]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[81]~feeder_combout\ = \key_debounce|shift\(80)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(80),
	combout => \key_debounce|shift[81]~feeder_combout\);

-- Location: FF_X82_Y11_N38
\key_debounce|shift[81]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[81]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(81));

-- Location: MLABCELL_X82_Y11_N33
\key_debounce|shift[82]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[82]~feeder_combout\ = \key_debounce|shift\(81)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(81),
	combout => \key_debounce|shift[82]~feeder_combout\);

-- Location: FF_X82_Y11_N35
\key_debounce|shift[82]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[82]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(82));

-- Location: LABCELL_X81_Y11_N15
\key_debounce|shift[83]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[83]~feeder_combout\ = \key_debounce|shift\(82)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(82),
	combout => \key_debounce|shift[83]~feeder_combout\);

-- Location: FF_X81_Y11_N17
\key_debounce|shift[83]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[83]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(83));

-- Location: MLABCELL_X82_Y11_N30
\key_debounce|shift[84]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[84]~feeder_combout\ = \key_debounce|shift\(83)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(83),
	combout => \key_debounce|shift[84]~feeder_combout\);

-- Location: FF_X82_Y11_N32
\key_debounce|shift[84]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[84]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(84));

-- Location: LABCELL_X83_Y11_N24
\key_debounce|shift[85]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[85]~feeder_combout\ = \key_debounce|shift\(84)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(84),
	combout => \key_debounce|shift[85]~feeder_combout\);

-- Location: FF_X83_Y11_N26
\key_debounce|shift[85]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[85]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(85));

-- Location: LABCELL_X81_Y11_N33
\key_debounce|shift[86]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[86]~feeder_combout\ = ( \key_debounce|shift\(85) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(85),
	combout => \key_debounce|shift[86]~feeder_combout\);

-- Location: FF_X81_Y11_N35
\key_debounce|shift[86]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[86]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(86));

-- Location: LABCELL_X81_Y11_N51
\key_debounce|shift[87]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[87]~feeder_combout\ = \key_debounce|shift\(86)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(86),
	combout => \key_debounce|shift[87]~feeder_combout\);

-- Location: FF_X81_Y11_N53
\key_debounce|shift[87]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[87]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(87));

-- Location: LABCELL_X81_Y11_N39
\key_debounce|shift[88]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[88]~feeder_combout\ = \key_debounce|shift\(87)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(87),
	combout => \key_debounce|shift[88]~feeder_combout\);

-- Location: FF_X81_Y11_N41
\key_debounce|shift[88]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[88]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(88));

-- Location: MLABCELL_X82_Y11_N15
\key_debounce|shift[89]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[89]~feeder_combout\ = \key_debounce|shift\(88)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(88),
	combout => \key_debounce|shift[89]~feeder_combout\);

-- Location: FF_X82_Y11_N17
\key_debounce|shift[89]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[89]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(89));

-- Location: MLABCELL_X82_Y11_N18
\key_debounce|shift[90]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[90]~feeder_combout\ = \key_debounce|shift\(89)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(89),
	combout => \key_debounce|shift[90]~feeder_combout\);

-- Location: FF_X82_Y11_N20
\key_debounce|shift[90]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[90]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(90));

-- Location: LABCELL_X81_Y11_N48
\key_debounce|shift[91]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[91]~feeder_combout\ = \key_debounce|shift\(90)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(90),
	combout => \key_debounce|shift[91]~feeder_combout\);

-- Location: FF_X81_Y11_N50
\key_debounce|shift[91]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[91]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(91));

-- Location: MLABCELL_X82_Y11_N57
\key_debounce|shift[92]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[92]~feeder_combout\ = \key_debounce|shift\(91)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(91),
	combout => \key_debounce|shift[92]~feeder_combout\);

-- Location: FF_X82_Y11_N59
\key_debounce|shift[92]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[92]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(92));

-- Location: LABCELL_X83_Y11_N12
\key_debounce|shift[93]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[93]~feeder_combout\ = \key_debounce|shift\(92)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(92),
	combout => \key_debounce|shift[93]~feeder_combout\);

-- Location: FF_X83_Y11_N14
\key_debounce|shift[93]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[93]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(93));

-- Location: LABCELL_X83_Y11_N39
\key_debounce|shift[94]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[94]~feeder_combout\ = \key_debounce|shift\(93)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(93),
	combout => \key_debounce|shift[94]~feeder_combout\);

-- Location: FF_X83_Y11_N41
\key_debounce|shift[94]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[94]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(94));

-- Location: LABCELL_X81_Y11_N12
\key_debounce|shift[95]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[95]~feeder_combout\ = \key_debounce|shift\(94)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(94),
	combout => \key_debounce|shift[95]~feeder_combout\);

-- Location: FF_X81_Y11_N14
\key_debounce|shift[95]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[95]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(95));

-- Location: MLABCELL_X82_Y11_N54
\key_debounce|shift[96]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[96]~feeder_combout\ = \key_debounce|shift\(95)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(95),
	combout => \key_debounce|shift[96]~feeder_combout\);

-- Location: FF_X82_Y11_N56
\key_debounce|shift[96]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[96]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(96));

-- Location: LABCELL_X79_Y10_N24
\key_debounce|shift[97]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[97]~feeder_combout\ = \key_debounce|shift\(96)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(96),
	combout => \key_debounce|shift[97]~feeder_combout\);

-- Location: FF_X79_Y10_N26
\key_debounce|shift[97]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[97]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(97));

-- Location: MLABCELL_X82_Y11_N21
\key_debounce|shift[98]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[98]~feeder_combout\ = \key_debounce|shift\(97)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(97),
	combout => \key_debounce|shift[98]~feeder_combout\);

-- Location: FF_X82_Y11_N23
\key_debounce|shift[98]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[98]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(98));

-- Location: MLABCELL_X82_Y11_N3
\key_debounce|shift[99]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[99]~feeder_combout\ = \key_debounce|shift\(98)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(98),
	combout => \key_debounce|shift[99]~feeder_combout\);

-- Location: FF_X82_Y11_N5
\key_debounce|shift[99]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[99]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(99));

-- Location: MLABCELL_X84_Y10_N51
\key_debounce|shift[100]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[100]~feeder_combout\ = \key_debounce|shift\(99)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(99),
	combout => \key_debounce|shift[100]~feeder_combout\);

-- Location: FF_X84_Y10_N53
\key_debounce|shift[100]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[100]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(100));

-- Location: LABCELL_X79_Y10_N51
\key_debounce|shift[101]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[101]~feeder_combout\ = ( \key_debounce|shift\(100) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(100),
	combout => \key_debounce|shift[101]~feeder_combout\);

-- Location: FF_X79_Y10_N53
\key_debounce|shift[101]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[101]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(101));

-- Location: LABCELL_X79_Y10_N30
\key_debounce|shift[102]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[102]~feeder_combout\ = \key_debounce|shift\(101)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(101),
	combout => \key_debounce|shift[102]~feeder_combout\);

-- Location: FF_X79_Y10_N32
\key_debounce|shift[102]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[102]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(102));

-- Location: LABCELL_X79_Y10_N33
\key_debounce|shift[103]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[103]~feeder_combout\ = \key_debounce|shift\(102)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(102),
	combout => \key_debounce|shift[103]~feeder_combout\);

-- Location: FF_X79_Y10_N35
\key_debounce|shift[103]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[103]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(103));

-- Location: LABCELL_X79_Y10_N12
\key_debounce|shift[104]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[104]~feeder_combout\ = \key_debounce|shift\(103)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(103),
	combout => \key_debounce|shift[104]~feeder_combout\);

-- Location: FF_X79_Y10_N14
\key_debounce|shift[104]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[104]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(104));

-- Location: LABCELL_X79_Y10_N15
\key_debounce|shift[105]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[105]~feeder_combout\ = \key_debounce|shift\(104)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(104),
	combout => \key_debounce|shift[105]~feeder_combout\);

-- Location: FF_X79_Y10_N17
\key_debounce|shift[105]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[105]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(105));

-- Location: LABCELL_X79_Y10_N6
\key_debounce|shift[106]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[106]~feeder_combout\ = \key_debounce|shift\(105)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(105),
	combout => \key_debounce|shift[106]~feeder_combout\);

-- Location: FF_X79_Y10_N8
\key_debounce|shift[106]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[106]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(106));

-- Location: LABCELL_X80_Y11_N30
\key_debounce|shift[107]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[107]~feeder_combout\ = \key_debounce|shift\(106)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(106),
	combout => \key_debounce|shift[107]~feeder_combout\);

-- Location: FF_X80_Y11_N32
\key_debounce|shift[107]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[107]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(107));

-- Location: LABCELL_X79_Y10_N9
\key_debounce|shift[108]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[108]~feeder_combout\ = \key_debounce|shift\(107)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(107),
	combout => \key_debounce|shift[108]~feeder_combout\);

-- Location: FF_X79_Y10_N11
\key_debounce|shift[108]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[108]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(108));

-- Location: LABCELL_X79_Y10_N39
\key_debounce|shift[109]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[109]~feeder_combout\ = \key_debounce|shift\(108)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(108),
	combout => \key_debounce|shift[109]~feeder_combout\);

-- Location: FF_X79_Y10_N41
\key_debounce|shift[109]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[109]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(109));

-- Location: LABCELL_X80_Y11_N6
\key_debounce|shift[110]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[110]~feeder_combout\ = \key_debounce|shift\(109)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(109),
	combout => \key_debounce|shift[110]~feeder_combout\);

-- Location: FF_X80_Y11_N8
\key_debounce|shift[110]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[110]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(110));

-- Location: LABCELL_X80_Y11_N51
\key_debounce|shift[111]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[111]~feeder_combout\ = \key_debounce|shift\(110)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(110),
	combout => \key_debounce|shift[111]~feeder_combout\);

-- Location: FF_X80_Y11_N53
\key_debounce|shift[111]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[111]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(111));

-- Location: LABCELL_X80_Y11_N24
\key_debounce|shift[112]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[112]~feeder_combout\ = \key_debounce|shift\(111)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(111),
	combout => \key_debounce|shift[112]~feeder_combout\);

-- Location: FF_X80_Y11_N26
\key_debounce|shift[112]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[112]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(112));

-- Location: LABCELL_X80_Y11_N33
\key_debounce|shift[113]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[113]~feeder_combout\ = \key_debounce|shift\(112)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(112),
	combout => \key_debounce|shift[113]~feeder_combout\);

-- Location: FF_X80_Y11_N35
\key_debounce|shift[113]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[113]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(113));

-- Location: LABCELL_X80_Y11_N3
\key_debounce|shift[114]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[114]~feeder_combout\ = \key_debounce|shift\(113)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(113),
	combout => \key_debounce|shift[114]~feeder_combout\);

-- Location: FF_X80_Y11_N5
\key_debounce|shift[114]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[114]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(114));

-- Location: LABCELL_X80_Y11_N48
\key_debounce|shift[115]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[115]~feeder_combout\ = \key_debounce|shift\(114)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(114),
	combout => \key_debounce|shift[115]~feeder_combout\);

-- Location: FF_X80_Y11_N50
\key_debounce|shift[115]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[115]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(115));

-- Location: LABCELL_X80_Y11_N9
\key_debounce|shift[116]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[116]~feeder_combout\ = \key_debounce|shift\(115)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(115),
	combout => \key_debounce|shift[116]~feeder_combout\);

-- Location: FF_X80_Y11_N11
\key_debounce|shift[116]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[116]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(116));

-- Location: LABCELL_X80_Y11_N15
\key_debounce|shift[117]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[117]~feeder_combout\ = \key_debounce|shift\(116)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(116),
	combout => \key_debounce|shift[117]~feeder_combout\);

-- Location: FF_X80_Y11_N17
\key_debounce|shift[117]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[117]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(117));

-- Location: LABCELL_X80_Y11_N0
\key_debounce|shift[118]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[118]~feeder_combout\ = \key_debounce|shift\(117)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(117),
	combout => \key_debounce|shift[118]~feeder_combout\);

-- Location: FF_X80_Y11_N2
\key_debounce|shift[118]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[118]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(118));

-- Location: LABCELL_X80_Y11_N39
\key_debounce|shift[119]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[119]~feeder_combout\ = \key_debounce|shift\(118)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(118),
	combout => \key_debounce|shift[119]~feeder_combout\);

-- Location: FF_X80_Y11_N41
\key_debounce|shift[119]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[119]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(119));

-- Location: LABCELL_X80_Y11_N27
\key_debounce|shift[120]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[120]~feeder_combout\ = \key_debounce|shift\(119)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(119),
	combout => \key_debounce|shift[120]~feeder_combout\);

-- Location: FF_X80_Y11_N29
\key_debounce|shift[120]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[120]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(120));

-- Location: MLABCELL_X78_Y11_N9
\key_debounce|shift[121]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[121]~feeder_combout\ = ( \key_debounce|shift\(120) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(120),
	combout => \key_debounce|shift[121]~feeder_combout\);

-- Location: FF_X78_Y11_N11
\key_debounce|shift[121]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[121]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(121));

-- Location: LABCELL_X80_Y13_N48
\key_debounce|shift[122]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[122]~feeder_combout\ = \key_debounce|shift\(121)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(121),
	combout => \key_debounce|shift[122]~feeder_combout\);

-- Location: FF_X80_Y13_N50
\key_debounce|shift[122]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[122]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(122));

-- Location: LABCELL_X80_Y13_N42
\key_debounce|shift[123]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[123]~feeder_combout\ = \key_debounce|shift\(122)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(122),
	combout => \key_debounce|shift[123]~feeder_combout\);

-- Location: FF_X80_Y13_N44
\key_debounce|shift[123]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[123]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(123));

-- Location: LABCELL_X80_Y13_N57
\key_debounce|shift[124]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[124]~feeder_combout\ = \key_debounce|shift\(123)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(123),
	combout => \key_debounce|shift[124]~feeder_combout\);

-- Location: FF_X80_Y13_N59
\key_debounce|shift[124]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[124]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(124));

-- Location: LABCELL_X81_Y12_N39
\key_debounce|shift[125]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[125]~feeder_combout\ = \key_debounce|shift\(124)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(124),
	combout => \key_debounce|shift[125]~feeder_combout\);

-- Location: FF_X81_Y12_N41
\key_debounce|shift[125]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[125]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(125));

-- Location: LABCELL_X80_Y13_N3
\key_debounce|shift[126]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[126]~feeder_combout\ = ( \key_debounce|shift\(125) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(125),
	combout => \key_debounce|shift[126]~feeder_combout\);

-- Location: FF_X80_Y13_N5
\key_debounce|shift[126]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[126]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(126));

-- Location: LABCELL_X80_Y13_N36
\key_debounce|shift[127]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[127]~feeder_combout\ = \key_debounce|shift\(126)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(126),
	combout => \key_debounce|shift[127]~feeder_combout\);

-- Location: FF_X80_Y13_N38
\key_debounce|shift[127]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[127]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(127));

-- Location: LABCELL_X80_Y13_N54
\key_debounce|shift[128]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[128]~feeder_combout\ = \key_debounce|shift\(127)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(127),
	combout => \key_debounce|shift[128]~feeder_combout\);

-- Location: FF_X80_Y13_N56
\key_debounce|shift[128]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[128]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(128));

-- Location: LABCELL_X81_Y12_N36
\key_debounce|shift[129]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[129]~feeder_combout\ = \key_debounce|shift\(128)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(128),
	combout => \key_debounce|shift[129]~feeder_combout\);

-- Location: FF_X81_Y12_N38
\key_debounce|shift[129]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[129]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(129));

-- Location: LABCELL_X80_Y13_N51
\key_debounce|shift[130]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[130]~feeder_combout\ = \key_debounce|shift\(129)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(129),
	combout => \key_debounce|shift[130]~feeder_combout\);

-- Location: FF_X80_Y13_N53
\key_debounce|shift[130]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[130]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(130));

-- Location: LABCELL_X80_Y13_N33
\key_debounce|shift[131]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[131]~feeder_combout\ = \key_debounce|shift\(130)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(130),
	combout => \key_debounce|shift[131]~feeder_combout\);

-- Location: FF_X80_Y13_N35
\key_debounce|shift[131]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[131]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(131));

-- Location: LABCELL_X80_Y13_N39
\key_debounce|shift[132]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[132]~feeder_combout\ = \key_debounce|shift\(131)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(131),
	combout => \key_debounce|shift[132]~feeder_combout\);

-- Location: FF_X80_Y13_N41
\key_debounce|shift[132]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[132]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(132));

-- Location: LABCELL_X79_Y10_N27
\key_debounce|shift[133]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[133]~feeder_combout\ = \key_debounce|shift\(132)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(132),
	combout => \key_debounce|shift[133]~feeder_combout\);

-- Location: FF_X79_Y10_N29
\key_debounce|shift[133]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[133]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(133));

-- Location: LABCELL_X81_Y12_N42
\key_debounce|shift[134]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[134]~feeder_combout\ = \key_debounce|shift\(133)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(133),
	combout => \key_debounce|shift[134]~feeder_combout\);

-- Location: FF_X81_Y12_N44
\key_debounce|shift[134]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[134]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(134));

-- Location: LABCELL_X79_Y13_N51
\key_debounce|shift[135]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[135]~feeder_combout\ = ( \key_debounce|shift\(134) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(134),
	combout => \key_debounce|shift[135]~feeder_combout\);

-- Location: FF_X79_Y13_N53
\key_debounce|shift[135]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[135]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(135));

-- Location: LABCELL_X79_Y13_N6
\key_debounce|shift[136]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[136]~feeder_combout\ = \key_debounce|shift\(135)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(135),
	combout => \key_debounce|shift[136]~feeder_combout\);

-- Location: FF_X79_Y13_N8
\key_debounce|shift[136]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[136]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(136));

-- Location: LABCELL_X79_Y13_N39
\key_debounce|shift[137]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[137]~feeder_combout\ = \key_debounce|shift\(136)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(136),
	combout => \key_debounce|shift[137]~feeder_combout\);

-- Location: FF_X79_Y13_N41
\key_debounce|shift[137]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[137]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(137));

-- Location: LABCELL_X79_Y13_N57
\key_debounce|shift[138]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[138]~feeder_combout\ = \key_debounce|shift\(137)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(137),
	combout => \key_debounce|shift[138]~feeder_combout\);

-- Location: FF_X79_Y13_N59
\key_debounce|shift[138]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[138]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(138));

-- Location: LABCELL_X79_Y13_N42
\key_debounce|shift[139]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[139]~feeder_combout\ = \key_debounce|shift\(138)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(138),
	combout => \key_debounce|shift[139]~feeder_combout\);

-- Location: FF_X79_Y13_N44
\key_debounce|shift[139]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[139]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(139));

-- Location: LABCELL_X79_Y13_N0
\key_debounce|shift[140]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[140]~feeder_combout\ = \key_debounce|shift\(139)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(139),
	combout => \key_debounce|shift[140]~feeder_combout\);

-- Location: FF_X79_Y13_N2
\key_debounce|shift[140]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[140]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(140));

-- Location: LABCELL_X79_Y13_N33
\key_debounce|shift[141]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[141]~feeder_combout\ = \key_debounce|shift\(140)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(140),
	combout => \key_debounce|shift[141]~feeder_combout\);

-- Location: FF_X79_Y13_N35
\key_debounce|shift[141]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[141]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(141));

-- Location: LABCELL_X79_Y13_N3
\key_debounce|shift[142]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[142]~feeder_combout\ = \key_debounce|shift\(141)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(141),
	combout => \key_debounce|shift[142]~feeder_combout\);

-- Location: FF_X79_Y13_N5
\key_debounce|shift[142]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[142]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(142));

-- Location: LABCELL_X79_Y13_N45
\key_debounce|shift[143]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[143]~feeder_combout\ = \key_debounce|shift\(142)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(142),
	combout => \key_debounce|shift[143]~feeder_combout\);

-- Location: FF_X79_Y13_N47
\key_debounce|shift[143]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[143]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(143));

-- Location: LABCELL_X79_Y13_N54
\key_debounce|shift[144]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[144]~feeder_combout\ = \key_debounce|shift\(143)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(143),
	combout => \key_debounce|shift[144]~feeder_combout\);

-- Location: FF_X79_Y13_N56
\key_debounce|shift[144]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[144]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(144));

-- Location: MLABCELL_X78_Y11_N33
\key_debounce|shift[145]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[145]~feeder_combout\ = ( \key_debounce|shift\(144) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(144),
	combout => \key_debounce|shift[145]~feeder_combout\);

-- Location: FF_X78_Y11_N35
\key_debounce|shift[145]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[145]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(145));

-- Location: LABCELL_X81_Y13_N3
\key_debounce|shift[146]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[146]~feeder_combout\ = \key_debounce|shift\(145)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(145),
	combout => \key_debounce|shift[146]~feeder_combout\);

-- Location: FF_X81_Y13_N5
\key_debounce|shift[146]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[146]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(146));

-- Location: LABCELL_X81_Y13_N12
\key_debounce|shift[147]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[147]~feeder_combout\ = \key_debounce|shift\(146)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(146),
	combout => \key_debounce|shift[147]~feeder_combout\);

-- Location: FF_X81_Y13_N14
\key_debounce|shift[147]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[147]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(147));

-- Location: LABCELL_X81_Y13_N18
\key_debounce|shift[148]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[148]~feeder_combout\ = \key_debounce|shift\(147)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(147),
	combout => \key_debounce|shift[148]~feeder_combout\);

-- Location: FF_X81_Y13_N20
\key_debounce|shift[148]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[148]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(148));

-- Location: LABCELL_X81_Y13_N33
\key_debounce|shift[149]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[149]~feeder_combout\ = \key_debounce|shift\(148)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(148),
	combout => \key_debounce|shift[149]~feeder_combout\);

-- Location: FF_X81_Y13_N35
\key_debounce|shift[149]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[149]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(149));

-- Location: LABCELL_X81_Y13_N27
\key_debounce|shift[150]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[150]~feeder_combout\ = \key_debounce|shift\(149)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(149),
	combout => \key_debounce|shift[150]~feeder_combout\);

-- Location: FF_X81_Y13_N29
\key_debounce|shift[150]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[150]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(150));

-- Location: LABCELL_X81_Y13_N39
\key_debounce|shift[151]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[151]~feeder_combout\ = \key_debounce|shift\(150)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(150),
	combout => \key_debounce|shift[151]~feeder_combout\);

-- Location: FF_X81_Y13_N41
\key_debounce|shift[151]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[151]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(151));

-- Location: LABCELL_X81_Y13_N24
\key_debounce|shift[152]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[152]~feeder_combout\ = \key_debounce|shift\(151)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(151),
	combout => \key_debounce|shift[152]~feeder_combout\);

-- Location: FF_X81_Y13_N26
\key_debounce|shift[152]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[152]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(152));

-- Location: MLABCELL_X82_Y13_N6
\key_debounce|shift[153]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[153]~feeder_combout\ = ( \key_debounce|shift\(152) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(152),
	combout => \key_debounce|shift[153]~feeder_combout\);

-- Location: FF_X82_Y13_N8
\key_debounce|shift[153]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[153]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(153));

-- Location: LABCELL_X81_Y13_N21
\key_debounce|shift[154]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[154]~feeder_combout\ = \key_debounce|shift\(153)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(153),
	combout => \key_debounce|shift[154]~feeder_combout\);

-- Location: FF_X81_Y13_N23
\key_debounce|shift[154]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[154]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(154));

-- Location: LABCELL_X81_Y13_N36
\key_debounce|shift[155]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[155]~feeder_combout\ = \key_debounce|shift\(154)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(154),
	combout => \key_debounce|shift[155]~feeder_combout\);

-- Location: FF_X81_Y13_N38
\key_debounce|shift[155]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[155]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(155));

-- Location: LABCELL_X81_Y13_N15
\key_debounce|shift[156]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[156]~feeder_combout\ = \key_debounce|shift\(155)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(155),
	combout => \key_debounce|shift[156]~feeder_combout\);

-- Location: FF_X81_Y13_N17
\key_debounce|shift[156]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[156]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(156));

-- Location: MLABCELL_X82_Y13_N33
\key_debounce|shift[157]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[157]~feeder_combout\ = \key_debounce|shift\(156)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(156),
	combout => \key_debounce|shift[157]~feeder_combout\);

-- Location: FF_X82_Y13_N35
\key_debounce|shift[157]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[157]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(157));

-- Location: MLABCELL_X82_Y13_N57
\key_debounce|shift[158]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[158]~feeder_combout\ = \key_debounce|shift\(157)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(157),
	combout => \key_debounce|shift[158]~feeder_combout\);

-- Location: FF_X82_Y13_N59
\key_debounce|shift[158]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[158]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(158));

-- Location: MLABCELL_X78_Y11_N12
\key_debounce|shift[159]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[159]~feeder_combout\ = ( \key_debounce|shift\(158) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(158),
	combout => \key_debounce|shift[159]~feeder_combout\);

-- Location: FF_X78_Y11_N14
\key_debounce|shift[159]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[159]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(159));

-- Location: MLABCELL_X82_Y13_N48
\key_debounce|shift[160]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[160]~feeder_combout\ = \key_debounce|shift\(159)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(159),
	combout => \key_debounce|shift[160]~feeder_combout\);

-- Location: FF_X82_Y13_N50
\key_debounce|shift[160]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[160]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(160));

-- Location: LABCELL_X85_Y14_N39
\key_debounce|shift[161]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[161]~feeder_combout\ = ( \key_debounce|shift\(160) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(160),
	combout => \key_debounce|shift[161]~feeder_combout\);

-- Location: FF_X85_Y14_N41
\key_debounce|shift[161]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[161]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(161));

-- Location: LABCELL_X83_Y14_N51
\key_debounce|shift[162]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[162]~feeder_combout\ = \key_debounce|shift\(161)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(161),
	combout => \key_debounce|shift[162]~feeder_combout\);

-- Location: FF_X83_Y14_N53
\key_debounce|shift[162]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[162]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(162));

-- Location: LABCELL_X81_Y13_N30
\key_debounce|shift[163]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[163]~feeder_combout\ = \key_debounce|shift\(162)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(162),
	combout => \key_debounce|shift[163]~feeder_combout\);

-- Location: FF_X81_Y13_N32
\key_debounce|shift[163]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[163]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(163));

-- Location: LABCELL_X81_Y13_N0
\key_debounce|shift[164]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[164]~feeder_combout\ = \key_debounce|shift\(163)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(163),
	combout => \key_debounce|shift[164]~feeder_combout\);

-- Location: FF_X81_Y13_N2
\key_debounce|shift[164]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[164]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(164));

-- Location: LABCELL_X83_Y14_N33
\key_debounce|shift[165]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[165]~feeder_combout\ = \key_debounce|shift\(164)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(164),
	combout => \key_debounce|shift[165]~feeder_combout\);

-- Location: FF_X83_Y14_N35
\key_debounce|shift[165]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[165]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(165));

-- Location: LABCELL_X83_Y14_N48
\key_debounce|shift[166]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[166]~feeder_combout\ = \key_debounce|shift\(165)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(165),
	combout => \key_debounce|shift[166]~feeder_combout\);

-- Location: FF_X83_Y14_N50
\key_debounce|shift[166]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[166]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(166));

-- Location: LABCELL_X83_Y14_N9
\key_debounce|shift[167]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[167]~feeder_combout\ = \key_debounce|shift\(166)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(166),
	combout => \key_debounce|shift[167]~feeder_combout\);

-- Location: FF_X83_Y14_N11
\key_debounce|shift[167]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[167]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(167));

-- Location: LABCELL_X83_Y14_N30
\key_debounce|shift[168]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[168]~feeder_combout\ = \key_debounce|shift\(167)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(167),
	combout => \key_debounce|shift[168]~feeder_combout\);

-- Location: FF_X83_Y14_N32
\key_debounce|shift[168]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[168]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(168));

-- Location: LABCELL_X85_Y14_N33
\key_debounce|shift[169]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[169]~feeder_combout\ = ( \key_debounce|shift\(168) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(168),
	combout => \key_debounce|shift[169]~feeder_combout\);

-- Location: FF_X85_Y14_N35
\key_debounce|shift[169]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[169]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(169));

-- Location: MLABCELL_X84_Y14_N18
\key_debounce|shift[170]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[170]~feeder_combout\ = \key_debounce|shift\(169)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(169),
	combout => \key_debounce|shift[170]~feeder_combout\);

-- Location: FF_X84_Y14_N20
\key_debounce|shift[170]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[170]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(170));

-- Location: MLABCELL_X84_Y14_N3
\key_debounce|shift[171]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[171]~feeder_combout\ = \key_debounce|shift\(170)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(170),
	combout => \key_debounce|shift[171]~feeder_combout\);

-- Location: FF_X84_Y14_N5
\key_debounce|shift[171]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[171]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(171));

-- Location: MLABCELL_X84_Y14_N33
\key_debounce|shift[172]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[172]~feeder_combout\ = ( \key_debounce|shift\(171) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(171),
	combout => \key_debounce|shift[172]~feeder_combout\);

-- Location: FF_X84_Y14_N35
\key_debounce|shift[172]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[172]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(172));

-- Location: MLABCELL_X84_Y14_N9
\key_debounce|shift[173]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[173]~feeder_combout\ = \key_debounce|shift\(172)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(172),
	combout => \key_debounce|shift[173]~feeder_combout\);

-- Location: FF_X84_Y14_N11
\key_debounce|shift[173]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[173]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(173));

-- Location: MLABCELL_X84_Y14_N27
\key_debounce|shift[174]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[174]~feeder_combout\ = \key_debounce|shift\(173)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(173),
	combout => \key_debounce|shift[174]~feeder_combout\);

-- Location: FF_X84_Y14_N29
\key_debounce|shift[174]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[174]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(174));

-- Location: MLABCELL_X84_Y14_N45
\key_debounce|shift[175]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[175]~feeder_combout\ = \key_debounce|shift\(174)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(174),
	combout => \key_debounce|shift[175]~feeder_combout\);

-- Location: FF_X84_Y14_N47
\key_debounce|shift[175]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[175]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(175));

-- Location: MLABCELL_X84_Y14_N30
\key_debounce|shift[176]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[176]~feeder_combout\ = \key_debounce|shift\(175)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(175),
	combout => \key_debounce|shift[176]~feeder_combout\);

-- Location: FF_X84_Y14_N32
\key_debounce|shift[176]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[176]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(176));

-- Location: MLABCELL_X84_Y14_N6
\key_debounce|shift[177]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[177]~feeder_combout\ = \key_debounce|shift\(176)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(176),
	combout => \key_debounce|shift[177]~feeder_combout\);

-- Location: FF_X84_Y14_N8
\key_debounce|shift[177]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[177]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(177));

-- Location: MLABCELL_X84_Y14_N24
\key_debounce|shift[178]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[178]~feeder_combout\ = \key_debounce|shift\(177)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(177),
	combout => \key_debounce|shift[178]~feeder_combout\);

-- Location: FF_X84_Y14_N26
\key_debounce|shift[178]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[178]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(178));

-- Location: LABCELL_X85_Y14_N24
\key_debounce|shift[179]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[179]~feeder_combout\ = ( \key_debounce|shift\(178) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(178),
	combout => \key_debounce|shift[179]~feeder_combout\);

-- Location: FF_X85_Y14_N26
\key_debounce|shift[179]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[179]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(179));

-- Location: MLABCELL_X84_Y14_N21
\key_debounce|shift[180]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[180]~feeder_combout\ = \key_debounce|shift\(179)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(179),
	combout => \key_debounce|shift[180]~feeder_combout\);

-- Location: FF_X84_Y14_N23
\key_debounce|shift[180]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[180]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(180));

-- Location: MLABCELL_X84_Y14_N0
\key_debounce|shift[181]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[181]~feeder_combout\ = \key_debounce|shift\(180)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(180),
	combout => \key_debounce|shift[181]~feeder_combout\);

-- Location: FF_X84_Y14_N2
\key_debounce|shift[181]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[181]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(181));

-- Location: MLABCELL_X84_Y14_N42
\key_debounce|shift[182]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[182]~feeder_combout\ = \key_debounce|shift\(181)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(181),
	combout => \key_debounce|shift[182]~feeder_combout\);

-- Location: FF_X84_Y14_N44
\key_debounce|shift[182]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[182]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(182));

-- Location: LABCELL_X85_Y14_N51
\key_debounce|shift[183]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[183]~feeder_combout\ = \key_debounce|shift\(182)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(182),
	combout => \key_debounce|shift[183]~feeder_combout\);

-- Location: FF_X85_Y14_N53
\key_debounce|shift[183]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[183]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(183));

-- Location: MLABCELL_X87_Y14_N21
\key_debounce|shift[184]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[184]~feeder_combout\ = \key_debounce|shift\(183)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(183),
	combout => \key_debounce|shift[184]~feeder_combout\);

-- Location: FF_X87_Y14_N23
\key_debounce|shift[184]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[184]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(184));

-- Location: LABCELL_X85_Y15_N24
\key_debounce|shift[185]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[185]~feeder_combout\ = \key_debounce|shift\(184)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(184),
	combout => \key_debounce|shift[185]~feeder_combout\);

-- Location: FF_X85_Y15_N26
\key_debounce|shift[185]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[185]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(185));

-- Location: MLABCELL_X87_Y14_N57
\key_debounce|shift[186]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[186]~feeder_combout\ = \key_debounce|shift\(185)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(185),
	combout => \key_debounce|shift[186]~feeder_combout\);

-- Location: FF_X87_Y14_N59
\key_debounce|shift[186]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[186]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(186));

-- Location: LABCELL_X85_Y14_N12
\key_debounce|shift[187]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[187]~feeder_combout\ = ( \key_debounce|shift\(186) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(186),
	combout => \key_debounce|shift[187]~feeder_combout\);

-- Location: FF_X85_Y14_N14
\key_debounce|shift[187]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[187]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(187));

-- Location: MLABCELL_X87_Y14_N18
\key_debounce|shift[188]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[188]~feeder_combout\ = \key_debounce|shift\(187)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(187),
	combout => \key_debounce|shift[188]~feeder_combout\);

-- Location: FF_X87_Y14_N20
\key_debounce|shift[188]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[188]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(188));

-- Location: MLABCELL_X87_Y14_N6
\key_debounce|shift[189]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[189]~feeder_combout\ = \key_debounce|shift\(188)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(188),
	combout => \key_debounce|shift[189]~feeder_combout\);

-- Location: FF_X87_Y14_N8
\key_debounce|shift[189]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[189]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(189));

-- Location: MLABCELL_X87_Y14_N12
\key_debounce|shift[190]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[190]~feeder_combout\ = \key_debounce|shift\(189)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(189),
	combout => \key_debounce|shift[190]~feeder_combout\);

-- Location: FF_X87_Y14_N14
\key_debounce|shift[190]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[190]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(190));

-- Location: MLABCELL_X87_Y14_N3
\key_debounce|shift[191]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[191]~feeder_combout\ = \key_debounce|shift\(190)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(190),
	combout => \key_debounce|shift[191]~feeder_combout\);

-- Location: FF_X87_Y14_N5
\key_debounce|shift[191]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[191]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(191));

-- Location: MLABCELL_X87_Y14_N15
\key_debounce|shift[192]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[192]~feeder_combout\ = \key_debounce|shift\(191)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(191),
	combout => \key_debounce|shift[192]~feeder_combout\);

-- Location: FF_X87_Y14_N17
\key_debounce|shift[192]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[192]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(192));

-- Location: MLABCELL_X87_Y14_N9
\key_debounce|shift[193]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[193]~feeder_combout\ = \key_debounce|shift\(192)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(192),
	combout => \key_debounce|shift[193]~feeder_combout\);

-- Location: FF_X87_Y14_N11
\key_debounce|shift[193]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[193]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(193));

-- Location: MLABCELL_X87_Y14_N54
\key_debounce|shift[194]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[194]~feeder_combout\ = \key_debounce|shift\(193)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(193),
	combout => \key_debounce|shift[194]~feeder_combout\);

-- Location: FF_X87_Y14_N56
\key_debounce|shift[194]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[194]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(194));

-- Location: MLABCELL_X84_Y13_N18
\key_debounce|shift[195]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[195]~feeder_combout\ = \key_debounce|shift\(194)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(194),
	combout => \key_debounce|shift[195]~feeder_combout\);

-- Location: FF_X84_Y13_N20
\key_debounce|shift[195]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[195]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(195));

-- Location: MLABCELL_X84_Y13_N30
\key_debounce|shift[196]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[196]~feeder_combout\ = \key_debounce|shift\(195)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(195),
	combout => \key_debounce|shift[196]~feeder_combout\);

-- Location: FF_X84_Y13_N32
\key_debounce|shift[196]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[196]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(196));

-- Location: MLABCELL_X87_Y14_N0
\key_debounce|shift[197]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[197]~feeder_combout\ = \key_debounce|shift\(196)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(196),
	combout => \key_debounce|shift[197]~feeder_combout\);

-- Location: FF_X87_Y14_N2
\key_debounce|shift[197]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[197]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(197));

-- Location: MLABCELL_X84_Y13_N36
\key_debounce|shift[198]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[198]~feeder_combout\ = \key_debounce|shift\(197)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(197),
	combout => \key_debounce|shift[198]~feeder_combout\);

-- Location: FF_X84_Y13_N38
\key_debounce|shift[198]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[198]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(198));

-- Location: MLABCELL_X84_Y13_N6
\key_debounce|shift[199]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[199]~feeder_combout\ = \key_debounce|shift\(198)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(198),
	combout => \key_debounce|shift[199]~feeder_combout\);

-- Location: FF_X84_Y13_N8
\key_debounce|shift[199]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[199]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(199));

-- Location: MLABCELL_X84_Y13_N3
\key_debounce|shift[200]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[200]~feeder_combout\ = \key_debounce|shift\(199)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(199),
	combout => \key_debounce|shift[200]~feeder_combout\);

-- Location: FF_X84_Y13_N5
\key_debounce|shift[200]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[200]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(200));

-- Location: MLABCELL_X84_Y13_N0
\key_debounce|shift[201]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[201]~feeder_combout\ = \key_debounce|shift\(200)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(200),
	combout => \key_debounce|shift[201]~feeder_combout\);

-- Location: FF_X84_Y13_N2
\key_debounce|shift[201]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[201]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(201));

-- Location: MLABCELL_X87_Y14_N30
\key_debounce|shift[202]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[202]~feeder_combout\ = \key_debounce|shift\(201)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(201),
	combout => \key_debounce|shift[202]~feeder_combout\);

-- Location: FF_X87_Y14_N32
\key_debounce|shift[202]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[202]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(202));

-- Location: MLABCELL_X84_Y13_N21
\key_debounce|shift[203]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[203]~feeder_combout\ = \key_debounce|shift\(202)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(202),
	combout => \key_debounce|shift[203]~feeder_combout\);

-- Location: FF_X84_Y13_N23
\key_debounce|shift[203]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[203]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(203));

-- Location: LABCELL_X85_Y15_N6
\key_debounce|shift[204]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[204]~feeder_combout\ = \key_debounce|shift\(203)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(203),
	combout => \key_debounce|shift[204]~feeder_combout\);

-- Location: FF_X85_Y15_N8
\key_debounce|shift[204]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[204]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(204));

-- Location: LABCELL_X85_Y15_N27
\key_debounce|shift[205]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[205]~feeder_combout\ = \key_debounce|shift\(204)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(204),
	combout => \key_debounce|shift[205]~feeder_combout\);

-- Location: FF_X85_Y15_N29
\key_debounce|shift[205]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[205]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(205));

-- Location: MLABCELL_X87_Y14_N33
\key_debounce|shift[206]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[206]~feeder_combout\ = \key_debounce|shift\(205)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(205),
	combout => \key_debounce|shift[206]~feeder_combout\);

-- Location: FF_X87_Y14_N35
\key_debounce|shift[206]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[206]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(206));

-- Location: MLABCELL_X84_Y13_N42
\key_debounce|shift[207]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[207]~feeder_combout\ = \key_debounce|shift\(206)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(206),
	combout => \key_debounce|shift[207]~feeder_combout\);

-- Location: FF_X84_Y13_N44
\key_debounce|shift[207]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[207]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(207));

-- Location: MLABCELL_X84_Y13_N39
\key_debounce|shift[208]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[208]~feeder_combout\ = \key_debounce|shift\(207)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(207),
	combout => \key_debounce|shift[208]~feeder_combout\);

-- Location: FF_X84_Y13_N41
\key_debounce|shift[208]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[208]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(208));

-- Location: LABCELL_X85_Y13_N15
\key_debounce|shift[209]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[209]~feeder_combout\ = \key_debounce|shift\(208)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(208),
	combout => \key_debounce|shift[209]~feeder_combout\);

-- Location: FF_X85_Y13_N17
\key_debounce|shift[209]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[209]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(209));

-- Location: LABCELL_X85_Y15_N9
\key_debounce|shift[210]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[210]~feeder_combout\ = \key_debounce|shift\(209)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(209),
	combout => \key_debounce|shift[210]~feeder_combout\);

-- Location: FF_X85_Y15_N11
\key_debounce|shift[210]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[210]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(210));

-- Location: MLABCELL_X84_Y13_N45
\key_debounce|shift[211]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[211]~feeder_combout\ = \key_debounce|shift\(210)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(210),
	combout => \key_debounce|shift[211]~feeder_combout\);

-- Location: FF_X84_Y13_N47
\key_debounce|shift[211]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[211]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(211));

-- Location: LABCELL_X83_Y13_N3
\key_debounce|shift[212]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[212]~feeder_combout\ = \key_debounce|shift\(211)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(211),
	combout => \key_debounce|shift[212]~feeder_combout\);

-- Location: FF_X83_Y13_N5
\key_debounce|shift[212]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[212]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(212));

-- Location: LABCELL_X83_Y13_N6
\key_debounce|shift[213]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[213]~feeder_combout\ = \key_debounce|shift\(212)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(212),
	combout => \key_debounce|shift[213]~feeder_combout\);

-- Location: FF_X83_Y13_N8
\key_debounce|shift[213]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[213]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(213));

-- Location: LABCELL_X83_Y13_N48
\key_debounce|shift[214]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[214]~feeder_combout\ = \key_debounce|shift\(213)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(213),
	combout => \key_debounce|shift[214]~feeder_combout\);

-- Location: FF_X83_Y13_N50
\key_debounce|shift[214]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[214]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(214));

-- Location: LABCELL_X83_Y13_N9
\key_debounce|shift[215]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[215]~feeder_combout\ = \key_debounce|shift\(214)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(214),
	combout => \key_debounce|shift[215]~feeder_combout\);

-- Location: FF_X83_Y13_N11
\key_debounce|shift[215]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[215]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(215));

-- Location: LABCELL_X83_Y13_N0
\key_debounce|shift[216]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[216]~feeder_combout\ = \key_debounce|shift\(215)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(215),
	combout => \key_debounce|shift[216]~feeder_combout\);

-- Location: FF_X83_Y13_N2
\key_debounce|shift[216]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[216]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(216));

-- Location: LABCELL_X83_Y13_N33
\key_debounce|shift[217]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[217]~feeder_combout\ = \key_debounce|shift\(216)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(216),
	combout => \key_debounce|shift[217]~feeder_combout\);

-- Location: FF_X83_Y13_N35
\key_debounce|shift[217]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[217]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(217));

-- Location: LABCELL_X83_Y13_N54
\key_debounce|shift[218]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[218]~feeder_combout\ = \key_debounce|shift\(217)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(217),
	combout => \key_debounce|shift[218]~feeder_combout\);

-- Location: FF_X83_Y13_N56
\key_debounce|shift[218]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[218]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(218));

-- Location: LABCELL_X79_Y14_N27
\key_debounce|shift[219]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[219]~feeder_combout\ = \key_debounce|shift\(218)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(218),
	combout => \key_debounce|shift[219]~feeder_combout\);

-- Location: FF_X79_Y14_N29
\key_debounce|shift[219]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[219]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(219));

-- Location: LABCELL_X83_Y13_N57
\key_debounce|shift[220]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[220]~feeder_combout\ = \key_debounce|shift\(219)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(219),
	combout => \key_debounce|shift[220]~feeder_combout\);

-- Location: FF_X83_Y13_N59
\key_debounce|shift[220]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[220]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(220));

-- Location: LABCELL_X83_Y13_N30
\key_debounce|shift[221]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[221]~feeder_combout\ = \key_debounce|shift\(220)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(220),
	combout => \key_debounce|shift[221]~feeder_combout\);

-- Location: FF_X83_Y13_N32
\key_debounce|shift[221]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[221]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(221));

-- Location: LABCELL_X83_Y13_N15
\key_debounce|shift[222]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[222]~feeder_combout\ = \key_debounce|shift\(221)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(221),
	combout => \key_debounce|shift[222]~feeder_combout\);

-- Location: FF_X83_Y13_N17
\key_debounce|shift[222]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[222]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(222));

-- Location: LABCELL_X83_Y14_N15
\key_debounce|shift[223]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[223]~feeder_combout\ = \key_debounce|shift\(222)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(222),
	combout => \key_debounce|shift[223]~feeder_combout\);

-- Location: FF_X83_Y14_N17
\key_debounce|shift[223]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[223]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(223));

-- Location: LABCELL_X83_Y15_N3
\key_debounce|shift[224]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[224]~feeder_combout\ = \key_debounce|shift\(223)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(223),
	combout => \key_debounce|shift[224]~feeder_combout\);

-- Location: FF_X83_Y15_N5
\key_debounce|shift[224]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[224]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(224));

-- Location: LABCELL_X83_Y15_N33
\key_debounce|shift[225]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[225]~feeder_combout\ = \key_debounce|shift\(224)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(224),
	combout => \key_debounce|shift[225]~feeder_combout\);

-- Location: FF_X83_Y15_N35
\key_debounce|shift[225]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[225]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(225));

-- Location: LABCELL_X83_Y15_N24
\key_debounce|shift[226]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[226]~feeder_combout\ = \key_debounce|shift\(225)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(225),
	combout => \key_debounce|shift[226]~feeder_combout\);

-- Location: FF_X83_Y15_N26
\key_debounce|shift[226]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[226]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(226));

-- Location: LABCELL_X83_Y15_N15
\key_debounce|shift[227]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[227]~feeder_combout\ = \key_debounce|shift\(226)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(226),
	combout => \key_debounce|shift[227]~feeder_combout\);

-- Location: FF_X83_Y15_N17
\key_debounce|shift[227]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[227]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(227));

-- Location: LABCELL_X83_Y15_N0
\key_debounce|shift[228]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[228]~feeder_combout\ = \key_debounce|shift\(227)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(227),
	combout => \key_debounce|shift[228]~feeder_combout\);

-- Location: FF_X83_Y15_N2
\key_debounce|shift[228]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[228]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(228));

-- Location: LABCELL_X83_Y15_N30
\key_debounce|shift[229]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[229]~feeder_combout\ = \key_debounce|shift\(228)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(228),
	combout => \key_debounce|shift[229]~feeder_combout\);

-- Location: FF_X83_Y15_N32
\key_debounce|shift[229]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[229]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(229));

-- Location: LABCELL_X83_Y15_N27
\key_debounce|shift[230]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[230]~feeder_combout\ = \key_debounce|shift\(229)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(229),
	combout => \key_debounce|shift[230]~feeder_combout\);

-- Location: FF_X83_Y15_N29
\key_debounce|shift[230]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[230]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(230));

-- Location: LABCELL_X83_Y15_N39
\key_debounce|shift[231]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[231]~feeder_combout\ = \key_debounce|shift\(230)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(230),
	combout => \key_debounce|shift[231]~feeder_combout\);

-- Location: FF_X83_Y15_N41
\key_debounce|shift[231]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[231]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(231));

-- Location: LABCELL_X83_Y15_N48
\key_debounce|shift[232]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[232]~feeder_combout\ = \key_debounce|shift\(231)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(231),
	combout => \key_debounce|shift[232]~feeder_combout\);

-- Location: FF_X83_Y15_N50
\key_debounce|shift[232]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[232]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(232));

-- Location: LABCELL_X80_Y14_N9
\key_debounce|shift[233]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[233]~feeder_combout\ = ( \key_debounce|shift\(232) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(232),
	combout => \key_debounce|shift[233]~feeder_combout\);

-- Location: FF_X80_Y14_N11
\key_debounce|shift[233]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[233]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(233));

-- Location: LABCELL_X79_Y14_N39
\key_debounce|shift[234]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[234]~feeder_combout\ = \key_debounce|shift\(233)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(233),
	combout => \key_debounce|shift[234]~feeder_combout\);

-- Location: FF_X79_Y14_N41
\key_debounce|shift[234]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[234]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(234));

-- Location: MLABCELL_X82_Y14_N3
\key_debounce|shift[235]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[235]~feeder_combout\ = \key_debounce|shift\(234)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(234),
	combout => \key_debounce|shift[235]~feeder_combout\);

-- Location: FF_X82_Y14_N5
\key_debounce|shift[235]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[235]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(235));

-- Location: MLABCELL_X82_Y13_N0
\key_debounce|shift[236]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[236]~feeder_combout\ = ( \key_debounce|shift\(235) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(235),
	combout => \key_debounce|shift[236]~feeder_combout\);

-- Location: FF_X82_Y13_N2
\key_debounce|shift[236]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[236]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(236));

-- Location: MLABCELL_X82_Y15_N9
\key_debounce|shift[237]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[237]~feeder_combout\ = \key_debounce|shift\(236)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(236),
	combout => \key_debounce|shift[237]~feeder_combout\);

-- Location: FF_X82_Y15_N11
\key_debounce|shift[237]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[237]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(237));

-- Location: MLABCELL_X82_Y15_N39
\key_debounce|shift[238]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[238]~feeder_combout\ = ( \key_debounce|shift\(237) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(237),
	combout => \key_debounce|shift[238]~feeder_combout\);

-- Location: FF_X82_Y15_N41
\key_debounce|shift[238]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[238]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(238));

-- Location: MLABCELL_X82_Y15_N54
\key_debounce|shift[239]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[239]~feeder_combout\ = \key_debounce|shift\(238)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(238),
	combout => \key_debounce|shift[239]~feeder_combout\);

-- Location: FF_X82_Y15_N56
\key_debounce|shift[239]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[239]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(239));

-- Location: MLABCELL_X82_Y15_N36
\key_debounce|shift[240]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[240]~feeder_combout\ = \key_debounce|shift\(239)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(239),
	combout => \key_debounce|shift[240]~feeder_combout\);

-- Location: FF_X82_Y15_N38
\key_debounce|shift[240]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[240]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(240));

-- Location: MLABCELL_X82_Y15_N45
\key_debounce|shift[241]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[241]~feeder_combout\ = \key_debounce|shift\(240)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(240),
	combout => \key_debounce|shift[241]~feeder_combout\);

-- Location: FF_X82_Y15_N47
\key_debounce|shift[241]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[241]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(241));

-- Location: MLABCELL_X82_Y15_N42
\key_debounce|shift[242]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[242]~feeder_combout\ = \key_debounce|shift\(241)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(241),
	combout => \key_debounce|shift[242]~feeder_combout\);

-- Location: FF_X82_Y15_N44
\key_debounce|shift[242]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[242]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(242));

-- Location: MLABCELL_X82_Y15_N30
\key_debounce|shift[243]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[243]~feeder_combout\ = \key_debounce|shift\(242)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(242),
	combout => \key_debounce|shift[243]~feeder_combout\);

-- Location: FF_X82_Y15_N32
\key_debounce|shift[243]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[243]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(243));

-- Location: MLABCELL_X82_Y15_N3
\key_debounce|shift[244]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[244]~feeder_combout\ = \key_debounce|shift\(243)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(243),
	combout => \key_debounce|shift[244]~feeder_combout\);

-- Location: FF_X82_Y15_N5
\key_debounce|shift[244]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[244]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(244));

-- Location: MLABCELL_X82_Y15_N6
\key_debounce|shift[245]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[245]~feeder_combout\ = \key_debounce|shift\(244)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(244),
	combout => \key_debounce|shift[245]~feeder_combout\);

-- Location: FF_X82_Y15_N8
\key_debounce|shift[245]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[245]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(245));

-- Location: MLABCELL_X82_Y15_N0
\key_debounce|shift[246]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[246]~feeder_combout\ = \key_debounce|shift\(245)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(245),
	combout => \key_debounce|shift[246]~feeder_combout\);

-- Location: FF_X82_Y15_N2
\key_debounce|shift[246]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[246]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(246));

-- Location: MLABCELL_X82_Y15_N21
\key_debounce|shift[247]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[247]~feeder_combout\ = \key_debounce|shift\(246)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(246),
	combout => \key_debounce|shift[247]~feeder_combout\);

-- Location: FF_X82_Y15_N23
\key_debounce|shift[247]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[247]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(247));

-- Location: LABCELL_X81_Y14_N18
\key_debounce|shift[248]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[248]~feeder_combout\ = \key_debounce|shift\(247)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(247),
	combout => \key_debounce|shift[248]~feeder_combout\);

-- Location: FF_X81_Y14_N20
\key_debounce|shift[248]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[248]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(248));

-- Location: LABCELL_X83_Y14_N6
\key_debounce|shift[249]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[249]~feeder_combout\ = \key_debounce|shift\(248)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(248),
	combout => \key_debounce|shift[249]~feeder_combout\);

-- Location: FF_X83_Y14_N8
\key_debounce|shift[249]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[249]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(249));

-- Location: LABCELL_X81_Y14_N27
\key_debounce|shift[250]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[250]~feeder_combout\ = \key_debounce|shift\(249)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(249),
	combout => \key_debounce|shift[250]~feeder_combout\);

-- Location: FF_X81_Y14_N29
\key_debounce|shift[250]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[250]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(250));

-- Location: LABCELL_X85_Y13_N21
\key_debounce|shift[251]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[251]~feeder_combout\ = \key_debounce|shift\(250)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(250),
	combout => \key_debounce|shift[251]~feeder_combout\);

-- Location: FF_X85_Y13_N23
\key_debounce|shift[251]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[251]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(251));

-- Location: LABCELL_X80_Y14_N57
\key_debounce|shift[252]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[252]~feeder_combout\ = \key_debounce|shift\(251)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(251),
	combout => \key_debounce|shift[252]~feeder_combout\);

-- Location: FF_X80_Y14_N59
\key_debounce|shift[252]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[252]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(252));

-- Location: LABCELL_X81_Y14_N33
\key_debounce|shift[253]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[253]~feeder_combout\ = \key_debounce|shift\(252)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(252),
	combout => \key_debounce|shift[253]~feeder_combout\);

-- Location: FF_X81_Y14_N35
\key_debounce|shift[253]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[253]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(253));

-- Location: LABCELL_X81_Y14_N45
\key_debounce|shift[254]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[254]~feeder_combout\ = \key_debounce|shift\(253)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(253),
	combout => \key_debounce|shift[254]~feeder_combout\);

-- Location: FF_X81_Y14_N47
\key_debounce|shift[254]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[254]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(254));

-- Location: LABCELL_X81_Y14_N30
\key_debounce|shift[255]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[255]~feeder_combout\ = \key_debounce|shift\(254)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(254),
	combout => \key_debounce|shift[255]~feeder_combout\);

-- Location: FF_X81_Y14_N32
\key_debounce|shift[255]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[255]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(255));

-- Location: LABCELL_X80_Y14_N54
\key_debounce|shift[256]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[256]~feeder_combout\ = \key_debounce|shift\(255)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(255),
	combout => \key_debounce|shift[256]~feeder_combout\);

-- Location: FF_X80_Y14_N56
\key_debounce|shift[256]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[256]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(256));

-- Location: LABCELL_X81_Y14_N24
\key_debounce|shift[257]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[257]~feeder_combout\ = \key_debounce|shift\(256)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(256),
	combout => \key_debounce|shift[257]~feeder_combout\);

-- Location: FF_X81_Y14_N26
\key_debounce|shift[257]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[257]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(257));

-- Location: LABCELL_X80_Y14_N15
\key_debounce|shift[258]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[258]~feeder_combout\ = \key_debounce|shift\(257)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(257),
	combout => \key_debounce|shift[258]~feeder_combout\);

-- Location: FF_X80_Y14_N17
\key_debounce|shift[258]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[258]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(258));

-- Location: LABCELL_X80_Y14_N12
\key_debounce|shift[259]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[259]~feeder_combout\ = \key_debounce|shift\(258)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(258),
	combout => \key_debounce|shift[259]~feeder_combout\);

-- Location: FF_X80_Y14_N14
\key_debounce|shift[259]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[259]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(259));

-- Location: LABCELL_X80_Y14_N18
\key_debounce|shift[260]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[260]~feeder_combout\ = \key_debounce|shift\(259)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(259),
	combout => \key_debounce|shift[260]~feeder_combout\);

-- Location: FF_X80_Y14_N20
\key_debounce|shift[260]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[260]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(260));

-- Location: LABCELL_X81_Y14_N21
\key_debounce|shift[261]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[261]~feeder_combout\ = \key_debounce|shift\(260)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(260),
	combout => \key_debounce|shift[261]~feeder_combout\);

-- Location: FF_X81_Y14_N23
\key_debounce|shift[261]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[261]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(261));

-- Location: LABCELL_X80_Y14_N21
\key_debounce|shift[262]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[262]~feeder_combout\ = \key_debounce|shift\(261)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(261),
	combout => \key_debounce|shift[262]~feeder_combout\);

-- Location: FF_X80_Y14_N23
\key_debounce|shift[262]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[262]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(262));

-- Location: LABCELL_X80_Y14_N30
\key_debounce|shift[263]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[263]~feeder_combout\ = \key_debounce|shift\(262)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(262),
	combout => \key_debounce|shift[263]~feeder_combout\);

-- Location: FF_X80_Y14_N32
\key_debounce|shift[263]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[263]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(263));

-- Location: LABCELL_X79_Y14_N45
\key_debounce|shift[264]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[264]~feeder_combout\ = \key_debounce|shift\(263)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(263),
	combout => \key_debounce|shift[264]~feeder_combout\);

-- Location: FF_X79_Y14_N47
\key_debounce|shift[264]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[264]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(264));

-- Location: LABCELL_X79_Y14_N36
\key_debounce|shift[265]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[265]~feeder_combout\ = \key_debounce|shift\(264)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(264),
	combout => \key_debounce|shift[265]~feeder_combout\);

-- Location: FF_X79_Y14_N38
\key_debounce|shift[265]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[265]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(265));

-- Location: LABCELL_X79_Y14_N3
\key_debounce|shift[266]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[266]~feeder_combout\ = \key_debounce|shift\(265)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(265),
	combout => \key_debounce|shift[266]~feeder_combout\);

-- Location: FF_X79_Y14_N5
\key_debounce|shift[266]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[266]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(266));

-- Location: MLABCELL_X82_Y13_N12
\key_debounce|shift[267]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[267]~feeder_combout\ = ( \key_debounce|shift\(266) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(266),
	combout => \key_debounce|shift[267]~feeder_combout\);

-- Location: FF_X82_Y13_N14
\key_debounce|shift[267]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[267]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(267));

-- Location: LABCELL_X79_Y14_N21
\key_debounce|shift[268]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[268]~feeder_combout\ = \key_debounce|shift\(267)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(267),
	combout => \key_debounce|shift[268]~feeder_combout\);

-- Location: FF_X79_Y14_N23
\key_debounce|shift[268]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[268]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(268));

-- Location: LABCELL_X79_Y14_N24
\key_debounce|shift[269]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[269]~feeder_combout\ = \key_debounce|shift\(268)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(268),
	combout => \key_debounce|shift[269]~feeder_combout\);

-- Location: FF_X79_Y14_N26
\key_debounce|shift[269]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[269]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(269));

-- Location: LABCELL_X79_Y14_N18
\key_debounce|shift[270]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[270]~feeder_combout\ = \key_debounce|shift\(269)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(269),
	combout => \key_debounce|shift[270]~feeder_combout\);

-- Location: FF_X79_Y14_N20
\key_debounce|shift[270]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[270]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(270));

-- Location: MLABCELL_X78_Y14_N30
\key_debounce|shift[271]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[271]~feeder_combout\ = \key_debounce|shift\(270)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(270),
	combout => \key_debounce|shift[271]~feeder_combout\);

-- Location: FF_X78_Y14_N32
\key_debounce|shift[271]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[271]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(271));

-- Location: LABCELL_X79_Y14_N42
\key_debounce|shift[272]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[272]~feeder_combout\ = \key_debounce|shift\(271)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(271),
	combout => \key_debounce|shift[272]~feeder_combout\);

-- Location: FF_X79_Y14_N44
\key_debounce|shift[272]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[272]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(272));

-- Location: LABCELL_X79_Y14_N30
\key_debounce|shift[273]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[273]~feeder_combout\ = \key_debounce|shift\(272)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(272),
	combout => \key_debounce|shift[273]~feeder_combout\);

-- Location: FF_X79_Y14_N32
\key_debounce|shift[273]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[273]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(273));

-- Location: LABCELL_X79_Y14_N6
\key_debounce|shift[274]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[274]~feeder_combout\ = \key_debounce|shift\(273)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(273),
	combout => \key_debounce|shift[274]~feeder_combout\);

-- Location: FF_X79_Y14_N8
\key_debounce|shift[274]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[274]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(274));

-- Location: MLABCELL_X82_Y14_N9
\key_debounce|shift[275]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[275]~feeder_combout\ = \key_debounce|shift\(274)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(274),
	combout => \key_debounce|shift[275]~feeder_combout\);

-- Location: FF_X82_Y14_N11
\key_debounce|shift[275]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[275]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(275));

-- Location: MLABCELL_X78_Y14_N54
\key_debounce|shift[276]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[276]~feeder_combout\ = \key_debounce|shift\(275)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(275),
	combout => \key_debounce|shift[276]~feeder_combout\);

-- Location: FF_X78_Y14_N56
\key_debounce|shift[276]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[276]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(276));

-- Location: MLABCELL_X78_Y14_N42
\key_debounce|shift[277]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[277]~feeder_combout\ = \key_debounce|shift\(276)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(276),
	combout => \key_debounce|shift[277]~feeder_combout\);

-- Location: FF_X78_Y14_N44
\key_debounce|shift[277]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[277]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(277));

-- Location: MLABCELL_X78_Y14_N0
\key_debounce|shift[278]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[278]~feeder_combout\ = \key_debounce|shift\(277)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(277),
	combout => \key_debounce|shift[278]~feeder_combout\);

-- Location: FF_X78_Y14_N2
\key_debounce|shift[278]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[278]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(278));

-- Location: MLABCELL_X78_Y14_N36
\key_debounce|shift[279]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[279]~feeder_combout\ = \key_debounce|shift\(278)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(278),
	combout => \key_debounce|shift[279]~feeder_combout\);

-- Location: FF_X78_Y14_N38
\key_debounce|shift[279]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[279]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(279));

-- Location: MLABCELL_X78_Y14_N18
\key_debounce|shift[280]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[280]~feeder_combout\ = \key_debounce|shift\(279)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(279),
	combout => \key_debounce|shift[280]~feeder_combout\);

-- Location: FF_X78_Y14_N20
\key_debounce|shift[280]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[280]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(280));

-- Location: MLABCELL_X78_Y14_N45
\key_debounce|shift[281]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[281]~feeder_combout\ = \key_debounce|shift\(280)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(280),
	combout => \key_debounce|shift[281]~feeder_combout\);

-- Location: FF_X78_Y14_N47
\key_debounce|shift[281]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[281]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(281));

-- Location: MLABCELL_X78_Y14_N3
\key_debounce|shift[282]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[282]~feeder_combout\ = \key_debounce|shift\(281)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(281),
	combout => \key_debounce|shift[282]~feeder_combout\);

-- Location: FF_X78_Y14_N5
\key_debounce|shift[282]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[282]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(282));

-- Location: MLABCELL_X78_Y14_N6
\key_debounce|shift[283]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[283]~feeder_combout\ = \key_debounce|shift\(282)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(282),
	combout => \key_debounce|shift[283]~feeder_combout\);

-- Location: FF_X78_Y14_N8
\key_debounce|shift[283]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[283]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(283));

-- Location: MLABCELL_X78_Y14_N57
\key_debounce|shift[284]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[284]~feeder_combout\ = \key_debounce|shift\(283)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(283),
	combout => \key_debounce|shift[284]~feeder_combout\);

-- Location: FF_X78_Y14_N59
\key_debounce|shift[284]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[284]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(284));

-- Location: LABCELL_X81_Y14_N42
\key_debounce|shift[285]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[285]~feeder_combout\ = \key_debounce|shift\(284)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(284),
	combout => \key_debounce|shift[285]~feeder_combout\);

-- Location: FF_X81_Y14_N44
\key_debounce|shift[285]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[285]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(285));

-- Location: MLABCELL_X78_Y14_N21
\key_debounce|shift[286]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[286]~feeder_combout\ = \key_debounce|shift\(285)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(285),
	combout => \key_debounce|shift[286]~feeder_combout\);

-- Location: FF_X78_Y14_N23
\key_debounce|shift[286]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[286]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(286));

-- Location: MLABCELL_X78_Y14_N39
\key_debounce|shift[287]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[287]~feeder_combout\ = \key_debounce|shift\(286)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(286),
	combout => \key_debounce|shift[287]~feeder_combout\);

-- Location: FF_X78_Y14_N41
\key_debounce|shift[287]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[287]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(287));

-- Location: MLABCELL_X78_Y14_N15
\key_debounce|shift[288]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[288]~feeder_combout\ = \key_debounce|shift\(287)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(287),
	combout => \key_debounce|shift[288]~feeder_combout\);

-- Location: FF_X78_Y14_N17
\key_debounce|shift[288]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[288]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(288));

-- Location: LABCELL_X80_Y17_N15
\key_debounce|shift[289]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[289]~feeder_combout\ = \key_debounce|shift\(288)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(288),
	combout => \key_debounce|shift[289]~feeder_combout\);

-- Location: FF_X80_Y17_N17
\key_debounce|shift[289]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[289]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(289));

-- Location: LABCELL_X80_Y17_N33
\key_debounce|shift[290]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[290]~feeder_combout\ = \key_debounce|shift\(289)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(289),
	combout => \key_debounce|shift[290]~feeder_combout\);

-- Location: FF_X80_Y17_N35
\key_debounce|shift[290]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[290]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(290));

-- Location: LABCELL_X79_Y14_N33
\key_debounce|shift[291]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[291]~feeder_combout\ = \key_debounce|shift\(290)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(290),
	combout => \key_debounce|shift[291]~feeder_combout\);

-- Location: FF_X79_Y14_N35
\key_debounce|shift[291]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[291]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(291));

-- Location: LABCELL_X79_Y14_N0
\key_debounce|shift[292]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[292]~feeder_combout\ = \key_debounce|shift\(291)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(291),
	combout => \key_debounce|shift[292]~feeder_combout\);

-- Location: FF_X79_Y14_N2
\key_debounce|shift[292]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[292]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(292));

-- Location: MLABCELL_X82_Y15_N57
\key_debounce|shift[293]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[293]~feeder_combout\ = \key_debounce|shift\(292)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(292),
	combout => \key_debounce|shift[293]~feeder_combout\);

-- Location: FF_X82_Y15_N59
\key_debounce|shift[293]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[293]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(293));

-- Location: MLABCELL_X82_Y15_N18
\key_debounce|shift[294]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[294]~feeder_combout\ = \key_debounce|shift\(293)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(293),
	combout => \key_debounce|shift[294]~feeder_combout\);

-- Location: FF_X82_Y15_N20
\key_debounce|shift[294]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[294]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(294));

-- Location: LABCELL_X80_Y16_N36
\key_debounce|shift[295]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[295]~feeder_combout\ = ( \key_debounce|shift\(294) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(294),
	combout => \key_debounce|shift[295]~feeder_combout\);

-- Location: FF_X80_Y16_N38
\key_debounce|shift[295]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[295]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(295));

-- Location: LABCELL_X80_Y17_N6
\key_debounce|shift[296]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[296]~feeder_combout\ = \key_debounce|shift\(295)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(295),
	combout => \key_debounce|shift[296]~feeder_combout\);

-- Location: FF_X80_Y17_N8
\key_debounce|shift[296]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[296]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(296));

-- Location: LABCELL_X80_Y17_N51
\key_debounce|shift[297]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[297]~feeder_combout\ = \key_debounce|shift\(296)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(296),
	combout => \key_debounce|shift[297]~feeder_combout\);

-- Location: FF_X80_Y17_N53
\key_debounce|shift[297]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[297]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(297));

-- Location: LABCELL_X81_Y14_N0
\key_debounce|shift[298]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[298]~feeder_combout\ = \key_debounce|shift\(297)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(297),
	combout => \key_debounce|shift[298]~feeder_combout\);

-- Location: FF_X81_Y14_N2
\key_debounce|shift[298]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[298]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(298));

-- Location: LABCELL_X83_Y16_N54
\key_debounce|shift[299]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[299]~feeder_combout\ = \key_debounce|shift\(298)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(298),
	combout => \key_debounce|shift[299]~feeder_combout\);

-- Location: FF_X83_Y16_N56
\key_debounce|shift[299]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[299]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(299));

-- Location: LABCELL_X83_Y16_N42
\key_debounce|shift[300]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[300]~feeder_combout\ = \key_debounce|shift\(299)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(299),
	combout => \key_debounce|shift[300]~feeder_combout\);

-- Location: FF_X83_Y16_N44
\key_debounce|shift[300]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[300]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(300));

-- Location: MLABCELL_X78_Y14_N33
\key_debounce|shift[301]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[301]~feeder_combout\ = \key_debounce|shift\(300)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(300),
	combout => \key_debounce|shift[301]~feeder_combout\);

-- Location: FF_X78_Y14_N35
\key_debounce|shift[301]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[301]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(301));

-- Location: LABCELL_X81_Y15_N9
\key_debounce|shift[302]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[302]~feeder_combout\ = \key_debounce|shift\(301)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(301),
	combout => \key_debounce|shift[302]~feeder_combout\);

-- Location: FF_X81_Y15_N11
\key_debounce|shift[302]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[302]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(302));

-- Location: LABCELL_X80_Y16_N3
\key_debounce|shift[303]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[303]~feeder_combout\ = \key_debounce|shift\(302)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(302),
	combout => \key_debounce|shift[303]~feeder_combout\);

-- Location: FF_X80_Y16_N5
\key_debounce|shift[303]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[303]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(303));

-- Location: LABCELL_X83_Y16_N45
\key_debounce|shift[304]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[304]~feeder_combout\ = \key_debounce|shift\(303)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(303),
	combout => \key_debounce|shift[304]~feeder_combout\);

-- Location: FF_X83_Y16_N47
\key_debounce|shift[304]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[304]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(304));

-- Location: LABCELL_X81_Y12_N30
\key_debounce|shift[305]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[305]~feeder_combout\ = \key_debounce|shift\(304)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(304),
	combout => \key_debounce|shift[305]~feeder_combout\);

-- Location: FF_X81_Y12_N32
\key_debounce|shift[305]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[305]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(305));

-- Location: MLABCELL_X84_Y13_N33
\key_debounce|shift[306]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[306]~feeder_combout\ = \key_debounce|shift\(305)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(305),
	combout => \key_debounce|shift[306]~feeder_combout\);

-- Location: FF_X84_Y13_N35
\key_debounce|shift[306]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[306]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(306));

-- Location: MLABCELL_X84_Y13_N57
\key_debounce|shift[307]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[307]~feeder_combout\ = \key_debounce|shift\(306)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(306),
	combout => \key_debounce|shift[307]~feeder_combout\);

-- Location: FF_X84_Y13_N59
\key_debounce|shift[307]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[307]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(307));

-- Location: MLABCELL_X84_Y13_N54
\key_debounce|shift[308]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[308]~feeder_combout\ = \key_debounce|shift\(307)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(307),
	combout => \key_debounce|shift[308]~feeder_combout\);

-- Location: FF_X84_Y13_N56
\key_debounce|shift[308]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[308]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(308));

-- Location: MLABCELL_X84_Y13_N9
\key_debounce|shift[309]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[309]~feeder_combout\ = \key_debounce|shift\(308)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(308),
	combout => \key_debounce|shift[309]~feeder_combout\);

-- Location: FF_X84_Y13_N11
\key_debounce|shift[309]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[309]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(309));

-- Location: LABCELL_X83_Y16_N57
\key_debounce|shift[310]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[310]~feeder_combout\ = \key_debounce|shift\(309)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(309),
	combout => \key_debounce|shift[310]~feeder_combout\);

-- Location: FF_X83_Y16_N59
\key_debounce|shift[310]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[310]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(310));

-- Location: LABCELL_X83_Y16_N51
\key_debounce|shift[311]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[311]~feeder_combout\ = \key_debounce|shift\(310)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(310),
	combout => \key_debounce|shift[311]~feeder_combout\);

-- Location: FF_X83_Y16_N53
\key_debounce|shift[311]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[311]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(311));

-- Location: LABCELL_X83_Y16_N39
\key_debounce|shift[312]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[312]~feeder_combout\ = \key_debounce|shift\(311)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(311),
	combout => \key_debounce|shift[312]~feeder_combout\);

-- Location: FF_X83_Y16_N41
\key_debounce|shift[312]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[312]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(312));

-- Location: LABCELL_X83_Y16_N6
\key_debounce|shift[313]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[313]~feeder_combout\ = \key_debounce|shift\(312)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(312),
	combout => \key_debounce|shift[313]~feeder_combout\);

-- Location: FF_X83_Y16_N8
\key_debounce|shift[313]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[313]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(313));

-- Location: LABCELL_X83_Y16_N0
\key_debounce|shift[314]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[314]~feeder_combout\ = \key_debounce|shift\(313)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(313),
	combout => \key_debounce|shift[314]~feeder_combout\);

-- Location: FF_X83_Y16_N2
\key_debounce|shift[314]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[314]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(314));

-- Location: LABCELL_X83_Y16_N48
\key_debounce|shift[315]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[315]~feeder_combout\ = \key_debounce|shift\(314)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(314),
	combout => \key_debounce|shift[315]~feeder_combout\);

-- Location: FF_X83_Y16_N50
\key_debounce|shift[315]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[315]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(315));

-- Location: LABCELL_X83_Y16_N36
\key_debounce|shift[316]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[316]~feeder_combout\ = \key_debounce|shift\(315)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(315),
	combout => \key_debounce|shift[316]~feeder_combout\);

-- Location: FF_X83_Y16_N38
\key_debounce|shift[316]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[316]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(316));

-- Location: LABCELL_X83_Y16_N33
\key_debounce|shift[317]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[317]~feeder_combout\ = \key_debounce|shift\(316)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(316),
	combout => \key_debounce|shift[317]~feeder_combout\);

-- Location: FF_X83_Y16_N35
\key_debounce|shift[317]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[317]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(317));

-- Location: LABCELL_X83_Y16_N9
\key_debounce|shift[318]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[318]~feeder_combout\ = \key_debounce|shift\(317)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(317),
	combout => \key_debounce|shift[318]~feeder_combout\);

-- Location: FF_X83_Y16_N11
\key_debounce|shift[318]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[318]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(318));

-- Location: LABCELL_X81_Y16_N54
\key_debounce|shift[319]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[319]~feeder_combout\ = \key_debounce|shift\(318)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(318),
	combout => \key_debounce|shift[319]~feeder_combout\);

-- Location: FF_X81_Y16_N56
\key_debounce|shift[319]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[319]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(319));

-- Location: LABCELL_X83_Y16_N3
\key_debounce|shift[320]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[320]~feeder_combout\ = ( \key_debounce|shift\(319) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(319),
	combout => \key_debounce|shift[320]~feeder_combout\);

-- Location: FF_X83_Y16_N5
\key_debounce|shift[320]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[320]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(320));

-- Location: LABCELL_X83_Y16_N30
\key_debounce|shift[321]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[321]~feeder_combout\ = \key_debounce|shift\(320)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(320),
	combout => \key_debounce|shift[321]~feeder_combout\);

-- Location: FF_X83_Y16_N32
\key_debounce|shift[321]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[321]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(321));

-- Location: LABCELL_X85_Y16_N3
\key_debounce|shift[322]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[322]~feeder_combout\ = ( \key_debounce|shift\(321) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(321),
	combout => \key_debounce|shift[322]~feeder_combout\);

-- Location: FF_X85_Y16_N5
\key_debounce|shift[322]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[322]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(322));

-- Location: LABCELL_X81_Y16_N3
\key_debounce|shift[323]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[323]~feeder_combout\ = \key_debounce|shift\(322)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(322),
	combout => \key_debounce|shift[323]~feeder_combout\);

-- Location: FF_X81_Y16_N5
\key_debounce|shift[323]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[323]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(323));

-- Location: LABCELL_X81_Y16_N36
\key_debounce|shift[324]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[324]~feeder_combout\ = \key_debounce|shift\(323)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(323),
	combout => \key_debounce|shift[324]~feeder_combout\);

-- Location: FF_X81_Y16_N38
\key_debounce|shift[324]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[324]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(324));

-- Location: LABCELL_X81_Y16_N39
\key_debounce|shift[325]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[325]~feeder_combout\ = \key_debounce|shift\(324)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(324),
	combout => \key_debounce|shift[325]~feeder_combout\);

-- Location: FF_X81_Y16_N41
\key_debounce|shift[325]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[325]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(325));

-- Location: LABCELL_X81_Y16_N9
\key_debounce|shift[326]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[326]~feeder_combout\ = \key_debounce|shift\(325)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(325),
	combout => \key_debounce|shift[326]~feeder_combout\);

-- Location: FF_X81_Y16_N11
\key_debounce|shift[326]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[326]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(326));

-- Location: LABCELL_X81_Y16_N48
\key_debounce|shift[327]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[327]~feeder_combout\ = \key_debounce|shift\(326)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(326),
	combout => \key_debounce|shift[327]~feeder_combout\);

-- Location: FF_X81_Y16_N50
\key_debounce|shift[327]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[327]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(327));

-- Location: LABCELL_X81_Y16_N30
\key_debounce|shift[328]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[328]~feeder_combout\ = \key_debounce|shift\(327)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(327),
	combout => \key_debounce|shift[328]~feeder_combout\);

-- Location: FF_X81_Y16_N32
\key_debounce|shift[328]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[328]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(328));

-- Location: LABCELL_X81_Y16_N0
\key_debounce|shift[329]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[329]~feeder_combout\ = ( \key_debounce|shift\(328) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(328),
	combout => \key_debounce|shift[329]~feeder_combout\);

-- Location: FF_X81_Y16_N2
\key_debounce|shift[329]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[329]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(329));

-- Location: LABCELL_X81_Y16_N6
\key_debounce|shift[330]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[330]~feeder_combout\ = \key_debounce|shift\(329)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(329),
	combout => \key_debounce|shift[330]~feeder_combout\);

-- Location: FF_X81_Y16_N8
\key_debounce|shift[330]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[330]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(330));

-- Location: LABCELL_X81_Y16_N51
\key_debounce|shift[331]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[331]~feeder_combout\ = \key_debounce|shift\(330)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(330),
	combout => \key_debounce|shift[331]~feeder_combout\);

-- Location: FF_X81_Y16_N53
\key_debounce|shift[331]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[331]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(331));

-- Location: LABCELL_X81_Y16_N33
\key_debounce|shift[332]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[332]~feeder_combout\ = \key_debounce|shift\(331)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(331),
	combout => \key_debounce|shift[332]~feeder_combout\);

-- Location: FF_X81_Y16_N35
\key_debounce|shift[332]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[332]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(332));

-- Location: MLABCELL_X82_Y15_N33
\key_debounce|shift[333]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[333]~feeder_combout\ = \key_debounce|shift\(332)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(332),
	combout => \key_debounce|shift[333]~feeder_combout\);

-- Location: FF_X82_Y15_N35
\key_debounce|shift[333]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[333]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(333));

-- Location: LABCELL_X81_Y17_N24
\key_debounce|shift[334]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[334]~feeder_combout\ = \key_debounce|shift\(333)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(333),
	combout => \key_debounce|shift[334]~feeder_combout\);

-- Location: FF_X81_Y17_N26
\key_debounce|shift[334]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[334]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(334));

-- Location: LABCELL_X81_Y16_N15
\key_debounce|shift[335]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[335]~feeder_combout\ = ( \key_debounce|shift\(334) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(334),
	combout => \key_debounce|shift[335]~feeder_combout\);

-- Location: FF_X81_Y16_N17
\key_debounce|shift[335]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[335]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(335));

-- Location: LABCELL_X81_Y17_N3
\key_debounce|shift[336]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[336]~feeder_combout\ = \key_debounce|shift\(335)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(335),
	combout => \key_debounce|shift[336]~feeder_combout\);

-- Location: FF_X81_Y17_N5
\key_debounce|shift[336]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[336]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(336));

-- Location: LABCELL_X81_Y17_N9
\key_debounce|shift[337]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[337]~feeder_combout\ = \key_debounce|shift\(336)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(336),
	combout => \key_debounce|shift[337]~feeder_combout\);

-- Location: FF_X81_Y17_N11
\key_debounce|shift[337]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[337]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(337));

-- Location: LABCELL_X81_Y17_N0
\key_debounce|shift[338]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[338]~feeder_combout\ = \key_debounce|shift\(337)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(337),
	combout => \key_debounce|shift[338]~feeder_combout\);

-- Location: FF_X81_Y17_N2
\key_debounce|shift[338]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[338]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(338));

-- Location: LABCELL_X81_Y17_N18
\key_debounce|shift[339]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[339]~feeder_combout\ = \key_debounce|shift\(338)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(338),
	combout => \key_debounce|shift[339]~feeder_combout\);

-- Location: FF_X81_Y17_N20
\key_debounce|shift[339]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[339]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(339));

-- Location: LABCELL_X81_Y17_N27
\key_debounce|shift[340]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[340]~feeder_combout\ = \key_debounce|shift\(339)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(339),
	combout => \key_debounce|shift[340]~feeder_combout\);

-- Location: FF_X81_Y17_N29
\key_debounce|shift[340]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[340]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(340));

-- Location: LABCELL_X81_Y17_N15
\key_debounce|shift[341]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[341]~feeder_combout\ = \key_debounce|shift\(340)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(340),
	combout => \key_debounce|shift[341]~feeder_combout\);

-- Location: FF_X81_Y17_N17
\key_debounce|shift[341]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[341]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(341));

-- Location: LABCELL_X81_Y17_N12
\key_debounce|shift[342]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[342]~feeder_combout\ = \key_debounce|shift\(341)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(341),
	combout => \key_debounce|shift[342]~feeder_combout\);

-- Location: FF_X81_Y17_N14
\key_debounce|shift[342]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[342]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(342));

-- Location: LABCELL_X79_Y15_N15
\key_debounce|shift[343]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[343]~feeder_combout\ = \key_debounce|shift\(342)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(342),
	combout => \key_debounce|shift[343]~feeder_combout\);

-- Location: FF_X79_Y15_N17
\key_debounce|shift[343]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[343]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(343));

-- Location: LABCELL_X81_Y17_N30
\key_debounce|shift[344]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[344]~feeder_combout\ = \key_debounce|shift\(343)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(343),
	combout => \key_debounce|shift[344]~feeder_combout\);

-- Location: FF_X81_Y17_N32
\key_debounce|shift[344]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[344]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(344));

-- Location: LABCELL_X81_Y17_N6
\key_debounce|shift[345]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[345]~feeder_combout\ = \key_debounce|shift\(344)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(344),
	combout => \key_debounce|shift[345]~feeder_combout\);

-- Location: FF_X81_Y17_N8
\key_debounce|shift[345]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[345]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(345));

-- Location: LABCELL_X80_Y17_N27
\key_debounce|shift[346]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[346]~feeder_combout\ = \key_debounce|shift\(345)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(345),
	combout => \key_debounce|shift[346]~feeder_combout\);

-- Location: FF_X80_Y17_N29
\key_debounce|shift[346]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[346]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(346));

-- Location: LABCELL_X79_Y15_N18
\key_debounce|shift[347]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[347]~feeder_combout\ = \key_debounce|shift\(346)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(346),
	combout => \key_debounce|shift[347]~feeder_combout\);

-- Location: FF_X79_Y15_N20
\key_debounce|shift[347]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[347]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(347));

-- Location: LABCELL_X80_Y17_N3
\key_debounce|shift[348]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[348]~feeder_combout\ = \key_debounce|shift\(347)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(347),
	combout => \key_debounce|shift[348]~feeder_combout\);

-- Location: FF_X80_Y17_N5
\key_debounce|shift[348]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[348]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(348));

-- Location: LABCELL_X81_Y17_N33
\key_debounce|shift[349]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[349]~feeder_combout\ = \key_debounce|shift\(348)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(348),
	combout => \key_debounce|shift[349]~feeder_combout\);

-- Location: FF_X81_Y17_N35
\key_debounce|shift[349]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[349]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(349));

-- Location: LABCELL_X80_Y17_N39
\key_debounce|shift[350]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[350]~feeder_combout\ = ( \key_debounce|shift\(349) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(349),
	combout => \key_debounce|shift[350]~feeder_combout\);

-- Location: FF_X80_Y17_N41
\key_debounce|shift[350]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[350]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(350));

-- Location: LABCELL_X80_Y17_N48
\key_debounce|shift[351]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[351]~feeder_combout\ = \key_debounce|shift\(350)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(350),
	combout => \key_debounce|shift[351]~feeder_combout\);

-- Location: FF_X80_Y17_N50
\key_debounce|shift[351]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[351]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(351));

-- Location: LABCELL_X80_Y17_N36
\key_debounce|shift[352]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[352]~feeder_combout\ = \key_debounce|shift\(351)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(351),
	combout => \key_debounce|shift[352]~feeder_combout\);

-- Location: FF_X80_Y17_N38
\key_debounce|shift[352]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[352]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(352));

-- Location: LABCELL_X80_Y17_N30
\key_debounce|shift[353]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[353]~feeder_combout\ = \key_debounce|shift\(352)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(352),
	combout => \key_debounce|shift[353]~feeder_combout\);

-- Location: FF_X80_Y17_N32
\key_debounce|shift[353]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[353]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(353));

-- Location: LABCELL_X80_Y17_N0
\key_debounce|shift[354]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[354]~feeder_combout\ = \key_debounce|shift\(353)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(353),
	combout => \key_debounce|shift[354]~feeder_combout\);

-- Location: FF_X80_Y17_N2
\key_debounce|shift[354]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[354]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(354));

-- Location: LABCELL_X80_Y17_N9
\key_debounce|shift[355]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[355]~feeder_combout\ = \key_debounce|shift\(354)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(354),
	combout => \key_debounce|shift[355]~feeder_combout\);

-- Location: FF_X80_Y17_N11
\key_debounce|shift[355]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[355]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(355));

-- Location: LABCELL_X80_Y17_N12
\key_debounce|shift[356]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[356]~feeder_combout\ = ( \key_debounce|shift\(355) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(355),
	combout => \key_debounce|shift[356]~feeder_combout\);

-- Location: FF_X80_Y17_N14
\key_debounce|shift[356]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[356]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(356));

-- Location: LABCELL_X85_Y13_N9
\key_debounce|shift[357]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[357]~feeder_combout\ = ( \key_debounce|shift\(356) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(356),
	combout => \key_debounce|shift[357]~feeder_combout\);

-- Location: FF_X85_Y13_N11
\key_debounce|shift[357]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[357]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(357));

-- Location: LABCELL_X85_Y13_N54
\key_debounce|shift[358]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[358]~feeder_combout\ = \key_debounce|shift\(357)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(357),
	combout => \key_debounce|shift[358]~feeder_combout\);

-- Location: FF_X85_Y13_N56
\key_debounce|shift[358]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[358]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(358));

-- Location: LABCELL_X79_Y15_N12
\key_debounce|shift[359]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[359]~feeder_combout\ = \key_debounce|shift\(358)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(358),
	combout => \key_debounce|shift[359]~feeder_combout\);

-- Location: FF_X79_Y15_N14
\key_debounce|shift[359]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[359]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(359));

-- Location: MLABCELL_X78_Y15_N3
\key_debounce|shift[360]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[360]~feeder_combout\ = \key_debounce|shift\(359)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(359),
	combout => \key_debounce|shift[360]~feeder_combout\);

-- Location: FF_X78_Y15_N5
\key_debounce|shift[360]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[360]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(360));

-- Location: MLABCELL_X78_Y15_N9
\key_debounce|shift[361]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[361]~feeder_combout\ = \key_debounce|shift\(360)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(360),
	combout => \key_debounce|shift[361]~feeder_combout\);

-- Location: FF_X78_Y15_N11
\key_debounce|shift[361]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[361]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(361));

-- Location: MLABCELL_X78_Y15_N27
\key_debounce|shift[362]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[362]~feeder_combout\ = \key_debounce|shift\(361)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(361),
	combout => \key_debounce|shift[362]~feeder_combout\);

-- Location: FF_X78_Y15_N29
\key_debounce|shift[362]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[362]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(362));

-- Location: LABCELL_X83_Y14_N12
\key_debounce|shift[363]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[363]~feeder_combout\ = \key_debounce|shift\(362)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(362),
	combout => \key_debounce|shift[363]~feeder_combout\);

-- Location: FF_X83_Y14_N14
\key_debounce|shift[363]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[363]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(363));

-- Location: MLABCELL_X78_Y15_N0
\key_debounce|shift[364]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[364]~feeder_combout\ = \key_debounce|shift\(363)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(363),
	combout => \key_debounce|shift[364]~feeder_combout\);

-- Location: FF_X78_Y15_N2
\key_debounce|shift[364]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[364]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(364));

-- Location: MLABCELL_X78_Y15_N30
\key_debounce|shift[365]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[365]~feeder_combout\ = \key_debounce|shift\(364)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(364),
	combout => \key_debounce|shift[365]~feeder_combout\);

-- Location: FF_X78_Y15_N32
\key_debounce|shift[365]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[365]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(365));

-- Location: MLABCELL_X78_Y15_N24
\key_debounce|shift[366]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[366]~feeder_combout\ = \key_debounce|shift\(365)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(365),
	combout => \key_debounce|shift[366]~feeder_combout\);

-- Location: FF_X78_Y15_N26
\key_debounce|shift[366]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[366]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(366));

-- Location: LABCELL_X79_Y15_N6
\key_debounce|shift[367]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[367]~feeder_combout\ = \key_debounce|shift\(366)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(366),
	combout => \key_debounce|shift[367]~feeder_combout\);

-- Location: FF_X79_Y15_N8
\key_debounce|shift[367]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[367]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(367));

-- Location: MLABCELL_X78_Y15_N21
\key_debounce|shift[368]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[368]~feeder_combout\ = \key_debounce|shift\(367)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(367),
	combout => \key_debounce|shift[368]~feeder_combout\);

-- Location: FF_X78_Y15_N23
\key_debounce|shift[368]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[368]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(368));

-- Location: MLABCELL_X78_Y15_N6
\key_debounce|shift[369]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[369]~feeder_combout\ = \key_debounce|shift\(368)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(368),
	combout => \key_debounce|shift[369]~feeder_combout\);

-- Location: FF_X78_Y15_N8
\key_debounce|shift[369]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[369]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(369));

-- Location: MLABCELL_X78_Y15_N18
\key_debounce|shift[370]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[370]~feeder_combout\ = \key_debounce|shift\(369)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(369),
	combout => \key_debounce|shift[370]~feeder_combout\);

-- Location: FF_X78_Y15_N20
\key_debounce|shift[370]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[370]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(370));

-- Location: MLABCELL_X78_Y15_N45
\key_debounce|shift[371]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[371]~feeder_combout\ = \key_debounce|shift\(370)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(370),
	combout => \key_debounce|shift[371]~feeder_combout\);

-- Location: FF_X78_Y15_N47
\key_debounce|shift[371]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[371]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(371));

-- Location: MLABCELL_X78_Y15_N42
\key_debounce|shift[372]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[372]~feeder_combout\ = \key_debounce|shift\(371)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(371),
	combout => \key_debounce|shift[372]~feeder_combout\);

-- Location: FF_X78_Y15_N44
\key_debounce|shift[372]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[372]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(372));

-- Location: MLABCELL_X78_Y15_N33
\key_debounce|shift[373]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[373]~feeder_combout\ = \key_debounce|shift\(372)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(372),
	combout => \key_debounce|shift[373]~feeder_combout\);

-- Location: FF_X78_Y15_N35
\key_debounce|shift[373]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[373]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(373));

-- Location: MLABCELL_X84_Y15_N12
\key_debounce|shift[374]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[374]~feeder_combout\ = \key_debounce|shift\(373)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(373),
	combout => \key_debounce|shift[374]~feeder_combout\);

-- Location: FF_X84_Y15_N14
\key_debounce|shift[374]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[374]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(374));

-- Location: LABCELL_X79_Y15_N21
\key_debounce|shift[375]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[375]~feeder_combout\ = \key_debounce|shift\(374)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(374),
	combout => \key_debounce|shift[375]~feeder_combout\);

-- Location: FF_X79_Y15_N23
\key_debounce|shift[375]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[375]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(375));

-- Location: MLABCELL_X84_Y15_N15
\key_debounce|shift[376]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[376]~feeder_combout\ = \key_debounce|shift\(375)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(375),
	combout => \key_debounce|shift[376]~feeder_combout\);

-- Location: FF_X84_Y15_N17
\key_debounce|shift[376]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[376]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(376));

-- Location: LABCELL_X85_Y13_N0
\key_debounce|shift[377]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[377]~feeder_combout\ = ( \key_debounce|shift\(376) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(376),
	combout => \key_debounce|shift[377]~feeder_combout\);

-- Location: FF_X85_Y13_N2
\key_debounce|shift[377]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[377]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(377));

-- Location: LABCELL_X83_Y15_N12
\key_debounce|shift[378]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[378]~feeder_combout\ = \key_debounce|shift\(377)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(377),
	combout => \key_debounce|shift[378]~feeder_combout\);

-- Location: FF_X83_Y15_N14
\key_debounce|shift[378]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[378]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(378));

-- Location: MLABCELL_X84_Y15_N51
\key_debounce|shift[379]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[379]~feeder_combout\ = \key_debounce|shift\(378)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(378),
	combout => \key_debounce|shift[379]~feeder_combout\);

-- Location: FF_X84_Y15_N53
\key_debounce|shift[379]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[379]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(379));

-- Location: MLABCELL_X84_Y15_N6
\key_debounce|shift[380]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[380]~feeder_combout\ = \key_debounce|shift\(379)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(379),
	combout => \key_debounce|shift[380]~feeder_combout\);

-- Location: FF_X84_Y15_N8
\key_debounce|shift[380]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[380]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(380));

-- Location: MLABCELL_X84_Y15_N9
\key_debounce|shift[381]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[381]~feeder_combout\ = \key_debounce|shift\(380)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(380),
	combout => \key_debounce|shift[381]~feeder_combout\);

-- Location: FF_X84_Y15_N11
\key_debounce|shift[381]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[381]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(381));

-- Location: LABCELL_X81_Y15_N6
\key_debounce|shift[382]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[382]~feeder_combout\ = ( \key_debounce|shift\(381) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(381),
	combout => \key_debounce|shift[382]~feeder_combout\);

-- Location: FF_X81_Y15_N8
\key_debounce|shift[382]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[382]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(382));

-- Location: LABCELL_X85_Y15_N51
\key_debounce|shift[383]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[383]~feeder_combout\ = \key_debounce|shift\(382)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(382),
	combout => \key_debounce|shift[383]~feeder_combout\);

-- Location: FF_X85_Y15_N53
\key_debounce|shift[383]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[383]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(383));

-- Location: LABCELL_X85_Y15_N30
\key_debounce|shift[384]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[384]~feeder_combout\ = \key_debounce|shift\(383)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(383),
	combout => \key_debounce|shift[384]~feeder_combout\);

-- Location: FF_X85_Y15_N32
\key_debounce|shift[384]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[384]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(384));

-- Location: LABCELL_X80_Y15_N51
\key_debounce|shift[385]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[385]~feeder_combout\ = \key_debounce|shift\(384)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(384),
	combout => \key_debounce|shift[385]~feeder_combout\);

-- Location: FF_X80_Y15_N53
\key_debounce|shift[385]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[385]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(385));

-- Location: LABCELL_X80_Y17_N45
\key_debounce|shift[386]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[386]~feeder_combout\ = \key_debounce|shift\(385)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(385),
	combout => \key_debounce|shift[386]~feeder_combout\);

-- Location: FF_X80_Y17_N47
\key_debounce|shift[386]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[386]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(386));

-- Location: LABCELL_X80_Y17_N42
\key_debounce|shift[387]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[387]~feeder_combout\ = \key_debounce|shift\(386)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(386),
	combout => \key_debounce|shift[387]~feeder_combout\);

-- Location: FF_X80_Y17_N44
\key_debounce|shift[387]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[387]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(387));

-- Location: LABCELL_X80_Y15_N33
\key_debounce|shift[388]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[388]~feeder_combout\ = \key_debounce|shift\(387)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(387),
	combout => \key_debounce|shift[388]~feeder_combout\);

-- Location: FF_X80_Y15_N35
\key_debounce|shift[388]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[388]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(388));

-- Location: LABCELL_X80_Y15_N3
\key_debounce|shift[389]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[389]~feeder_combout\ = \key_debounce|shift\(388)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(388),
	combout => \key_debounce|shift[389]~feeder_combout\);

-- Location: FF_X80_Y15_N5
\key_debounce|shift[389]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[389]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(389));

-- Location: LABCELL_X80_Y15_N42
\key_debounce|shift[390]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[390]~feeder_combout\ = \key_debounce|shift\(389)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(389),
	combout => \key_debounce|shift[390]~feeder_combout\);

-- Location: FF_X80_Y15_N44
\key_debounce|shift[390]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[390]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(390));

-- Location: LABCELL_X85_Y15_N42
\key_debounce|shift[391]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[391]~feeder_combout\ = \key_debounce|shift\(390)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(390),
	combout => \key_debounce|shift[391]~feeder_combout\);

-- Location: FF_X85_Y15_N44
\key_debounce|shift[391]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[391]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(391));

-- Location: LABCELL_X80_Y15_N6
\key_debounce|shift[392]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[392]~feeder_combout\ = \key_debounce|shift\(391)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(391),
	combout => \key_debounce|shift[392]~feeder_combout\);

-- Location: FF_X80_Y15_N8
\key_debounce|shift[392]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[392]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(392));

-- Location: LABCELL_X80_Y15_N0
\key_debounce|shift[393]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[393]~feeder_combout\ = \key_debounce|shift\(392)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(392),
	combout => \key_debounce|shift[393]~feeder_combout\);

-- Location: FF_X80_Y15_N2
\key_debounce|shift[393]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[393]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(393));

-- Location: LABCELL_X80_Y15_N45
\key_debounce|shift[394]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[394]~feeder_combout\ = \key_debounce|shift\(393)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(393),
	combout => \key_debounce|shift[394]~feeder_combout\);

-- Location: FF_X80_Y15_N47
\key_debounce|shift[394]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[394]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(394));

-- Location: LABCELL_X79_Y15_N27
\key_debounce|shift[395]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[395]~feeder_combout\ = \key_debounce|shift\(394)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(394),
	combout => \key_debounce|shift[395]~feeder_combout\);

-- Location: FF_X79_Y15_N29
\key_debounce|shift[395]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[395]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(395));

-- Location: LABCELL_X80_Y15_N9
\key_debounce|shift[396]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[396]~feeder_combout\ = \key_debounce|shift\(395)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(395),
	combout => \key_debounce|shift[396]~feeder_combout\);

-- Location: FF_X80_Y15_N11
\key_debounce|shift[396]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[396]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(396));

-- Location: LABCELL_X80_Y15_N54
\key_debounce|shift[397]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[397]~feeder_combout\ = \key_debounce|shift\(396)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(396),
	combout => \key_debounce|shift[397]~feeder_combout\);

-- Location: FF_X80_Y15_N56
\key_debounce|shift[397]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[397]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(397));

-- Location: LABCELL_X80_Y15_N30
\key_debounce|shift[398]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[398]~feeder_combout\ = \key_debounce|shift\(397)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(397),
	combout => \key_debounce|shift[398]~feeder_combout\);

-- Location: FF_X80_Y15_N32
\key_debounce|shift[398]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[398]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(398));

-- Location: LABCELL_X85_Y15_N48
\key_debounce|shift[399]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[399]~feeder_combout\ = \key_debounce|shift\(398)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(398),
	combout => \key_debounce|shift[399]~feeder_combout\);

-- Location: FF_X85_Y15_N50
\key_debounce|shift[399]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[399]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(399));

-- Location: LABCELL_X85_Y15_N33
\key_debounce|shift[400]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[400]~feeder_combout\ = \key_debounce|shift\(399)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(399),
	combout => \key_debounce|shift[400]~feeder_combout\);

-- Location: FF_X85_Y15_N35
\key_debounce|shift[400]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[400]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(400));

-- Location: LABCELL_X80_Y15_N57
\key_debounce|shift[401]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[401]~feeder_combout\ = \key_debounce|shift\(400)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(400),
	combout => \key_debounce|shift[401]~feeder_combout\);

-- Location: FF_X80_Y15_N59
\key_debounce|shift[401]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[401]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(401));

-- Location: LABCELL_X79_Y15_N9
\key_debounce|shift[402]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[402]~feeder_combout\ = \key_debounce|shift\(401)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(401),
	combout => \key_debounce|shift[402]~feeder_combout\);

-- Location: FF_X79_Y15_N11
\key_debounce|shift[402]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[402]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(402));

-- Location: LABCELL_X79_Y15_N24
\key_debounce|shift[403]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[403]~feeder_combout\ = \key_debounce|shift\(402)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(402),
	combout => \key_debounce|shift[403]~feeder_combout\);

-- Location: FF_X79_Y15_N26
\key_debounce|shift[403]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[403]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(403));

-- Location: LABCELL_X79_Y15_N30
\key_debounce|shift[404]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[404]~feeder_combout\ = \key_debounce|shift\(403)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(403),
	combout => \key_debounce|shift[404]~feeder_combout\);

-- Location: FF_X79_Y15_N32
\key_debounce|shift[404]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[404]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(404));

-- Location: LABCELL_X85_Y15_N45
\key_debounce|shift[405]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[405]~feeder_combout\ = \key_debounce|shift\(404)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(404),
	combout => \key_debounce|shift[405]~feeder_combout\);

-- Location: FF_X85_Y15_N47
\key_debounce|shift[405]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[405]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(405));

-- Location: LABCELL_X80_Y17_N24
\key_debounce|shift[406]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[406]~feeder_combout\ = \key_debounce|shift\(405)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(405),
	combout => \key_debounce|shift[406]~feeder_combout\);

-- Location: FF_X80_Y17_N26
\key_debounce|shift[406]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[406]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(406));

-- Location: MLABCELL_X82_Y17_N6
\key_debounce|shift[407]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[407]~feeder_combout\ = \key_debounce|shift\(406)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(406),
	combout => \key_debounce|shift[407]~feeder_combout\);

-- Location: FF_X82_Y17_N8
\key_debounce|shift[407]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[407]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(407));

-- Location: MLABCELL_X82_Y17_N33
\key_debounce|shift[408]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[408]~feeder_combout\ = \key_debounce|shift\(407)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(407),
	combout => \key_debounce|shift[408]~feeder_combout\);

-- Location: FF_X82_Y17_N35
\key_debounce|shift[408]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[408]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(408));

-- Location: LABCELL_X85_Y15_N39
\key_debounce|shift[409]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[409]~feeder_combout\ = \key_debounce|shift\(408)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(408),
	combout => \key_debounce|shift[409]~feeder_combout\);

-- Location: FF_X85_Y15_N41
\key_debounce|shift[409]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[409]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(409));

-- Location: MLABCELL_X82_Y17_N21
\key_debounce|shift[410]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[410]~feeder_combout\ = ( \key_debounce|shift\(409) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(409),
	combout => \key_debounce|shift[410]~feeder_combout\);

-- Location: FF_X82_Y17_N23
\key_debounce|shift[410]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[410]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(410));

-- Location: MLABCELL_X82_Y17_N0
\key_debounce|shift[411]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[411]~feeder_combout\ = \key_debounce|shift\(410)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(410),
	combout => \key_debounce|shift[411]~feeder_combout\);

-- Location: FF_X82_Y17_N2
\key_debounce|shift[411]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[411]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(411));

-- Location: MLABCELL_X82_Y17_N30
\key_debounce|shift[412]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[412]~feeder_combout\ = \key_debounce|shift\(411)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(411),
	combout => \key_debounce|shift[412]~feeder_combout\);

-- Location: FF_X82_Y17_N32
\key_debounce|shift[412]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[412]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(412));

-- Location: LABCELL_X85_Y15_N36
\key_debounce|shift[413]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[413]~feeder_combout\ = \key_debounce|shift\(412)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(412),
	combout => \key_debounce|shift[413]~feeder_combout\);

-- Location: FF_X85_Y15_N38
\key_debounce|shift[413]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[413]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(413));

-- Location: MLABCELL_X82_Y17_N57
\key_debounce|shift[414]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[414]~feeder_combout\ = ( \key_debounce|shift\(413) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(413),
	combout => \key_debounce|shift[414]~feeder_combout\);

-- Location: FF_X82_Y17_N59
\key_debounce|shift[414]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[414]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(414));

-- Location: MLABCELL_X82_Y17_N42
\key_debounce|shift[415]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[415]~feeder_combout\ = \key_debounce|shift\(414)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(414),
	combout => \key_debounce|shift[415]~feeder_combout\);

-- Location: FF_X82_Y17_N44
\key_debounce|shift[415]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[415]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(415));

-- Location: MLABCELL_X82_Y17_N54
\key_debounce|shift[416]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[416]~feeder_combout\ = \key_debounce|shift\(415)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(415),
	combout => \key_debounce|shift[416]~feeder_combout\);

-- Location: FF_X82_Y17_N56
\key_debounce|shift[416]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[416]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(416));

-- Location: LABCELL_X83_Y17_N39
\key_debounce|shift[417]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[417]~feeder_combout\ = \key_debounce|shift\(416)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(416),
	combout => \key_debounce|shift[417]~feeder_combout\);

-- Location: FF_X83_Y17_N41
\key_debounce|shift[417]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[417]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(417));

-- Location: MLABCELL_X82_Y17_N18
\key_debounce|shift[418]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[418]~feeder_combout\ = ( \key_debounce|shift\(417) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(417),
	combout => \key_debounce|shift[418]~feeder_combout\);

-- Location: FF_X82_Y17_N20
\key_debounce|shift[418]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[418]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(418));

-- Location: MLABCELL_X82_Y17_N45
\key_debounce|shift[419]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[419]~feeder_combout\ = \key_debounce|shift\(418)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(418),
	combout => \key_debounce|shift[419]~feeder_combout\);

-- Location: FF_X82_Y17_N47
\key_debounce|shift[419]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[419]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(419));

-- Location: LABCELL_X83_Y17_N42
\key_debounce|shift[420]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[420]~feeder_combout\ = \key_debounce|shift\(419)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(419),
	combout => \key_debounce|shift[420]~feeder_combout\);

-- Location: FF_X83_Y17_N44
\key_debounce|shift[420]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[420]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(420));

-- Location: LABCELL_X83_Y17_N36
\key_debounce|shift[421]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[421]~feeder_combout\ = \key_debounce|shift\(420)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(420),
	combout => \key_debounce|shift[421]~feeder_combout\);

-- Location: FF_X83_Y17_N38
\key_debounce|shift[421]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[421]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(421));

-- Location: LABCELL_X83_Y17_N21
\key_debounce|shift[422]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[422]~feeder_combout\ = \key_debounce|shift\(421)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(421),
	combout => \key_debounce|shift[422]~feeder_combout\);

-- Location: FF_X83_Y17_N23
\key_debounce|shift[422]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[422]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(422));

-- Location: MLABCELL_X82_Y17_N9
\key_debounce|shift[423]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[423]~feeder_combout\ = \key_debounce|shift\(422)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(422),
	combout => \key_debounce|shift[423]~feeder_combout\);

-- Location: FF_X82_Y17_N11
\key_debounce|shift[423]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[423]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(423));

-- Location: LABCELL_X83_Y17_N18
\key_debounce|shift[424]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[424]~feeder_combout\ = \key_debounce|shift\(423)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(423),
	combout => \key_debounce|shift[424]~feeder_combout\);

-- Location: FF_X83_Y17_N20
\key_debounce|shift[424]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[424]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(424));

-- Location: MLABCELL_X87_Y17_N30
\key_debounce|shift[425]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[425]~feeder_combout\ = ( \key_debounce|shift\(424) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(424),
	combout => \key_debounce|shift[425]~feeder_combout\);

-- Location: FF_X87_Y17_N32
\key_debounce|shift[425]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[425]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(425));

-- Location: LABCELL_X83_Y17_N45
\key_debounce|shift[426]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[426]~feeder_combout\ = \key_debounce|shift\(425)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(425),
	combout => \key_debounce|shift[426]~feeder_combout\);

-- Location: FF_X83_Y17_N47
\key_debounce|shift[426]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[426]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(426));

-- Location: MLABCELL_X82_Y17_N3
\key_debounce|shift[427]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[427]~feeder_combout\ = ( \key_debounce|shift\(426) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(426),
	combout => \key_debounce|shift[427]~feeder_combout\);

-- Location: FF_X82_Y17_N5
\key_debounce|shift[427]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[427]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(427));

-- Location: LABCELL_X85_Y17_N48
\key_debounce|shift[428]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[428]~feeder_combout\ = \key_debounce|shift\(427)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(427),
	combout => \key_debounce|shift[428]~feeder_combout\);

-- Location: FF_X85_Y17_N50
\key_debounce|shift[428]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[428]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(428));

-- Location: LABCELL_X83_Y17_N30
\key_debounce|shift[429]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[429]~feeder_combout\ = \key_debounce|shift\(428)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(428),
	combout => \key_debounce|shift[429]~feeder_combout\);

-- Location: FF_X83_Y17_N32
\key_debounce|shift[429]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[429]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(429));

-- Location: LABCELL_X83_Y17_N33
\key_debounce|shift[430]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[430]~feeder_combout\ = \key_debounce|shift\(429)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(429),
	combout => \key_debounce|shift[430]~feeder_combout\);

-- Location: FF_X83_Y17_N35
\key_debounce|shift[430]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[430]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(430));

-- Location: MLABCELL_X84_Y16_N42
\key_debounce|shift[431]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[431]~feeder_combout\ = \key_debounce|shift\(430)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(430),
	combout => \key_debounce|shift[431]~feeder_combout\);

-- Location: FF_X84_Y16_N44
\key_debounce|shift[431]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[431]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(431));

-- Location: LABCELL_X80_Y15_N48
\key_debounce|shift[432]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[432]~feeder_combout\ = \key_debounce|shift\(431)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(431),
	combout => \key_debounce|shift[432]~feeder_combout\);

-- Location: FF_X80_Y15_N50
\key_debounce|shift[432]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[432]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(432));

-- Location: LABCELL_X81_Y14_N3
\key_debounce|shift[433]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[433]~feeder_combout\ = \key_debounce|shift\(432)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(432),
	combout => \key_debounce|shift[433]~feeder_combout\);

-- Location: FF_X81_Y14_N5
\key_debounce|shift[433]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[433]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(433));

-- Location: LABCELL_X81_Y14_N36
\key_debounce|shift[434]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[434]~feeder_combout\ = \key_debounce|shift\(433)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(433),
	combout => \key_debounce|shift[434]~feeder_combout\);

-- Location: FF_X81_Y14_N38
\key_debounce|shift[434]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[434]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(434));

-- Location: MLABCELL_X84_Y16_N3
\key_debounce|shift[435]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[435]~feeder_combout\ = \key_debounce|shift\(434)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(434),
	combout => \key_debounce|shift[435]~feeder_combout\);

-- Location: FF_X84_Y16_N5
\key_debounce|shift[435]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[435]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(435));

-- Location: MLABCELL_X84_Y15_N27
\key_debounce|shift[436]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[436]~feeder_combout\ = \key_debounce|shift\(435)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(435),
	combout => \key_debounce|shift[436]~feeder_combout\);

-- Location: FF_X84_Y15_N29
\key_debounce|shift[436]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[436]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(436));

-- Location: MLABCELL_X84_Y15_N30
\key_debounce|shift[437]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[437]~feeder_combout\ = \key_debounce|shift\(436)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(436),
	combout => \key_debounce|shift[437]~feeder_combout\);

-- Location: FF_X84_Y15_N32
\key_debounce|shift[437]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[437]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(437));

-- Location: MLABCELL_X84_Y15_N24
\key_debounce|shift[438]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[438]~feeder_combout\ = \key_debounce|shift\(437)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(437),
	combout => \key_debounce|shift[438]~feeder_combout\);

-- Location: FF_X84_Y15_N26
\key_debounce|shift[438]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[438]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(438));

-- Location: MLABCELL_X84_Y16_N0
\key_debounce|shift[439]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[439]~feeder_combout\ = \key_debounce|shift\(438)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(438),
	combout => \key_debounce|shift[439]~feeder_combout\);

-- Location: FF_X84_Y16_N2
\key_debounce|shift[439]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[439]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(439));

-- Location: LABCELL_X81_Y14_N39
\key_debounce|shift[440]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[440]~feeder_combout\ = \key_debounce|shift\(439)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(439),
	combout => \key_debounce|shift[440]~feeder_combout\);

-- Location: FF_X81_Y14_N41
\key_debounce|shift[440]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[440]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(440));

-- Location: LABCELL_X85_Y18_N18
\key_debounce|shift[441]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[441]~feeder_combout\ = \key_debounce|shift\(440)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(440),
	combout => \key_debounce|shift[441]~feeder_combout\);

-- Location: FF_X85_Y18_N20
\key_debounce|shift[441]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[441]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(441));

-- Location: MLABCELL_X87_Y15_N33
\key_debounce|shift[442]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[442]~feeder_combout\ = \key_debounce|shift\(441)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(441),
	combout => \key_debounce|shift[442]~feeder_combout\);

-- Location: FF_X87_Y15_N35
\key_debounce|shift[442]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[442]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(442));

-- Location: LABCELL_X83_Y13_N51
\key_debounce|shift[443]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[443]~feeder_combout\ = \key_debounce|shift\(442)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(442),
	combout => \key_debounce|shift[443]~feeder_combout\);

-- Location: FF_X83_Y13_N53
\key_debounce|shift[443]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[443]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(443));

-- Location: MLABCELL_X84_Y15_N48
\key_debounce|shift[444]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[444]~feeder_combout\ = \key_debounce|shift\(443)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(443),
	combout => \key_debounce|shift[444]~feeder_combout\);

-- Location: FF_X84_Y15_N50
\key_debounce|shift[444]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[444]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(444));

-- Location: MLABCELL_X84_Y15_N33
\key_debounce|shift[445]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[445]~feeder_combout\ = \key_debounce|shift\(444)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(444),
	combout => \key_debounce|shift[445]~feeder_combout\);

-- Location: FF_X84_Y15_N35
\key_debounce|shift[445]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[445]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(445));

-- Location: LABCELL_X79_Y15_N33
\key_debounce|shift[446]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[446]~feeder_combout\ = \key_debounce|shift\(445)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(445),
	combout => \key_debounce|shift[446]~feeder_combout\);

-- Location: FF_X79_Y15_N35
\key_debounce|shift[446]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[446]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(446));

-- Location: LABCELL_X81_Y15_N33
\key_debounce|shift[447]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[447]~feeder_combout\ = \key_debounce|shift\(446)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(446),
	combout => \key_debounce|shift[447]~feeder_combout\);

-- Location: FF_X81_Y15_N35
\key_debounce|shift[447]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[447]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(447));

-- Location: LABCELL_X81_Y15_N30
\key_debounce|shift[448]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[448]~feeder_combout\ = \key_debounce|shift\(447)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(447),
	combout => \key_debounce|shift[448]~feeder_combout\);

-- Location: FF_X81_Y15_N32
\key_debounce|shift[448]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[448]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(448));

-- Location: LABCELL_X85_Y17_N54
\key_debounce|shift[449]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[449]~feeder_combout\ = ( \key_debounce|shift\(448) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(448),
	combout => \key_debounce|shift[449]~feeder_combout\);

-- Location: FF_X85_Y17_N56
\key_debounce|shift[449]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[449]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(449));

-- Location: LABCELL_X85_Y17_N39
\key_debounce|shift[450]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[450]~feeder_combout\ = \key_debounce|shift\(449)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(449),
	combout => \key_debounce|shift[450]~feeder_combout\);

-- Location: FF_X85_Y17_N41
\key_debounce|shift[450]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[450]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(450));

-- Location: MLABCELL_X84_Y16_N27
\key_debounce|shift[451]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[451]~feeder_combout\ = \key_debounce|shift\(450)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(450),
	combout => \key_debounce|shift[451]~feeder_combout\);

-- Location: FF_X84_Y16_N29
\key_debounce|shift[451]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[451]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(451));

-- Location: MLABCELL_X84_Y16_N18
\key_debounce|shift[452]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[452]~feeder_combout\ = \key_debounce|shift\(451)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(451),
	combout => \key_debounce|shift[452]~feeder_combout\);

-- Location: FF_X84_Y16_N20
\key_debounce|shift[452]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[452]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(452));

-- Location: LABCELL_X85_Y17_N3
\key_debounce|shift[453]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[453]~feeder_combout\ = ( \key_debounce|shift\(452) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(452),
	combout => \key_debounce|shift[453]~feeder_combout\);

-- Location: FF_X85_Y17_N5
\key_debounce|shift[453]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[453]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(453));

-- Location: LABCELL_X85_Y17_N33
\key_debounce|shift[454]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[454]~feeder_combout\ = \key_debounce|shift\(453)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(453),
	combout => \key_debounce|shift[454]~feeder_combout\);

-- Location: FF_X85_Y17_N35
\key_debounce|shift[454]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[454]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(454));

-- Location: MLABCELL_X84_Y16_N24
\key_debounce|shift[455]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[455]~feeder_combout\ = \key_debounce|shift\(454)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(454),
	combout => \key_debounce|shift[455]~feeder_combout\);

-- Location: FF_X84_Y16_N26
\key_debounce|shift[455]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[455]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(455));

-- Location: MLABCELL_X84_Y16_N45
\key_debounce|shift[456]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[456]~feeder_combout\ = \key_debounce|shift\(455)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(455),
	combout => \key_debounce|shift[456]~feeder_combout\);

-- Location: FF_X84_Y16_N47
\key_debounce|shift[456]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[456]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(456));

-- Location: LABCELL_X85_Y18_N45
\key_debounce|shift[457]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[457]~feeder_combout\ = \key_debounce|shift\(456)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(456),
	combout => \key_debounce|shift[457]~feeder_combout\);

-- Location: FF_X85_Y18_N47
\key_debounce|shift[457]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[457]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(457));

-- Location: LABCELL_X85_Y18_N33
\key_debounce|shift[458]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[458]~feeder_combout\ = \key_debounce|shift\(457)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(457),
	combout => \key_debounce|shift[458]~feeder_combout\);

-- Location: FF_X85_Y18_N35
\key_debounce|shift[458]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[458]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(458));

-- Location: LABCELL_X85_Y18_N30
\key_debounce|shift[459]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[459]~feeder_combout\ = \key_debounce|shift\(458)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(458),
	combout => \key_debounce|shift[459]~feeder_combout\);

-- Location: FF_X85_Y18_N32
\key_debounce|shift[459]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[459]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(459));

-- Location: LABCELL_X85_Y18_N21
\key_debounce|shift[460]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[460]~feeder_combout\ = \key_debounce|shift\(459)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(459),
	combout => \key_debounce|shift[460]~feeder_combout\);

-- Location: FF_X85_Y18_N23
\key_debounce|shift[460]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[460]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(460));

-- Location: LABCELL_X85_Y18_N42
\key_debounce|shift[461]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[461]~feeder_combout\ = \key_debounce|shift\(460)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(460),
	combout => \key_debounce|shift[461]~feeder_combout\);

-- Location: FF_X85_Y18_N44
\key_debounce|shift[461]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[461]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(461));

-- Location: LABCELL_X85_Y18_N6
\key_debounce|shift[462]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[462]~feeder_combout\ = \key_debounce|shift\(461)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(461),
	combout => \key_debounce|shift[462]~feeder_combout\);

-- Location: FF_X85_Y18_N8
\key_debounce|shift[462]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[462]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(462));

-- Location: LABCELL_X85_Y17_N51
\key_debounce|shift[463]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[463]~feeder_combout\ = ( \key_debounce|shift\(462) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(462),
	combout => \key_debounce|shift[463]~feeder_combout\);

-- Location: FF_X85_Y17_N53
\key_debounce|shift[463]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[463]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(463));

-- Location: LABCELL_X85_Y18_N36
\key_debounce|shift[464]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[464]~feeder_combout\ = \key_debounce|shift\(463)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(463),
	combout => \key_debounce|shift[464]~feeder_combout\);

-- Location: FF_X85_Y18_N38
\key_debounce|shift[464]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[464]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(464));

-- Location: LABCELL_X85_Y18_N39
\key_debounce|shift[465]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[465]~feeder_combout\ = \key_debounce|shift\(464)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(464),
	combout => \key_debounce|shift[465]~feeder_combout\);

-- Location: FF_X85_Y18_N41
\key_debounce|shift[465]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[465]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(465));

-- Location: LABCELL_X85_Y18_N9
\key_debounce|shift[466]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[466]~feeder_combout\ = ( \key_debounce|shift\(465) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(465),
	combout => \key_debounce|shift[466]~feeder_combout\);

-- Location: FF_X85_Y18_N11
\key_debounce|shift[466]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[466]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(466));

-- Location: LABCELL_X85_Y18_N27
\key_debounce|shift[467]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[467]~feeder_combout\ = \key_debounce|shift\(466)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(466),
	combout => \key_debounce|shift[467]~feeder_combout\);

-- Location: FF_X85_Y18_N29
\key_debounce|shift[467]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[467]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(467));

-- Location: LABCELL_X85_Y18_N3
\key_debounce|shift[468]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[468]~feeder_combout\ = \key_debounce|shift\(467)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(467),
	combout => \key_debounce|shift[468]~feeder_combout\);

-- Location: FF_X85_Y18_N5
\key_debounce|shift[468]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[468]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(468));

-- Location: LABCELL_X85_Y18_N0
\key_debounce|shift[469]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[469]~feeder_combout\ = \key_debounce|shift\(468)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(468),
	combout => \key_debounce|shift[469]~feeder_combout\);

-- Location: FF_X85_Y18_N2
\key_debounce|shift[469]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[469]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(469));

-- Location: LABCELL_X85_Y17_N0
\key_debounce|shift[470]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[470]~feeder_combout\ = \key_debounce|shift\(469)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(469),
	combout => \key_debounce|shift[470]~feeder_combout\);

-- Location: FF_X85_Y17_N2
\key_debounce|shift[470]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[470]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(470));

-- Location: LABCELL_X85_Y17_N15
\key_debounce|shift[471]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[471]~feeder_combout\ = \key_debounce|shift\(470)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(470),
	combout => \key_debounce|shift[471]~feeder_combout\);

-- Location: FF_X85_Y17_N17
\key_debounce|shift[471]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[471]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(471));

-- Location: LABCELL_X85_Y17_N57
\key_debounce|shift[472]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[472]~feeder_combout\ = \key_debounce|shift\(471)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(471),
	combout => \key_debounce|shift[472]~feeder_combout\);

-- Location: FF_X85_Y17_N59
\key_debounce|shift[472]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[472]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(472));

-- Location: LABCELL_X85_Y17_N30
\key_debounce|shift[473]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[473]~feeder_combout\ = \key_debounce|shift\(472)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(472),
	combout => \key_debounce|shift[473]~feeder_combout\);

-- Location: FF_X85_Y17_N32
\key_debounce|shift[473]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[473]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(473));

-- Location: LABCELL_X85_Y17_N12
\key_debounce|shift[474]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[474]~feeder_combout\ = \key_debounce|shift\(473)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(473),
	combout => \key_debounce|shift[474]~feeder_combout\);

-- Location: FF_X85_Y17_N14
\key_debounce|shift[474]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[474]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(474));

-- Location: LABCELL_X85_Y17_N36
\key_debounce|shift[475]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[475]~feeder_combout\ = \key_debounce|shift\(474)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(474),
	combout => \key_debounce|shift[475]~feeder_combout\);

-- Location: FF_X85_Y17_N38
\key_debounce|shift[475]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[475]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(475));

-- Location: MLABCELL_X84_Y16_N39
\key_debounce|shift[476]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[476]~feeder_combout\ = \key_debounce|shift\(475)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(475),
	combout => \key_debounce|shift[476]~feeder_combout\);

-- Location: FF_X84_Y16_N41
\key_debounce|shift[476]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[476]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(476));

-- Location: MLABCELL_X87_Y15_N27
\key_debounce|shift[477]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[477]~feeder_combout\ = \key_debounce|shift\(476)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(476),
	combout => \key_debounce|shift[477]~feeder_combout\);

-- Location: FF_X87_Y15_N29
\key_debounce|shift[477]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[477]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(477));

-- Location: MLABCELL_X84_Y16_N36
\key_debounce|shift[478]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[478]~feeder_combout\ = \key_debounce|shift\(477)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(477),
	combout => \key_debounce|shift[478]~feeder_combout\);

-- Location: FF_X84_Y16_N38
\key_debounce|shift[478]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[478]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(478));

-- Location: MLABCELL_X84_Y16_N30
\key_debounce|shift[479]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[479]~feeder_combout\ = \key_debounce|shift\(478)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(478),
	combout => \key_debounce|shift[479]~feeder_combout\);

-- Location: FF_X84_Y16_N32
\key_debounce|shift[479]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[479]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(479));

-- Location: MLABCELL_X84_Y17_N51
\key_debounce|shift[480]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[480]~feeder_combout\ = \key_debounce|shift\(479)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(479),
	combout => \key_debounce|shift[480]~feeder_combout\);

-- Location: FF_X84_Y17_N53
\key_debounce|shift[480]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[480]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(480));

-- Location: MLABCELL_X84_Y16_N48
\key_debounce|is_LOW~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~32_combout\ = ( !\key_debounce|shift\(478) & ( !\key_debounce|shift\(454) & ( (!\key_debounce|shift\(480) & (!\key_debounce|shift\(456) & (!\key_debounce|shift\(452) & !\key_debounce|shift\(476)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(480),
	datab => \key_debounce|ALT_INV_shift\(456),
	datac => \key_debounce|ALT_INV_shift\(452),
	datad => \key_debounce|ALT_INV_shift\(476),
	datae => \key_debounce|ALT_INV_shift\(478),
	dataf => \key_debounce|ALT_INV_shift\(454),
	combout => \key_debounce|is_LOW~32_combout\);

-- Location: LABCELL_X80_Y15_N18
\key_debounce|is_LOW~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~29_combout\ = ( !\key_debounce|shift\(394) & ( !\key_debounce|shift\(396) & ( (!\key_debounce|shift\(398) & (!\key_debounce|shift\(390) & (!\key_debounce|shift\(388) & !\key_debounce|shift\(392)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(398),
	datab => \key_debounce|ALT_INV_shift\(390),
	datac => \key_debounce|ALT_INV_shift\(388),
	datad => \key_debounce|ALT_INV_shift\(392),
	datae => \key_debounce|ALT_INV_shift\(394),
	dataf => \key_debounce|ALT_INV_shift\(396),
	combout => \key_debounce|is_LOW~29_combout\);

-- Location: LABCELL_X81_Y15_N48
\key_debounce|is_LOW~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~30_combout\ = ( !\key_debounce|shift\(402) & ( !\key_debounce|shift\(450) & ( (!\key_debounce|shift\(446) & (!\key_debounce|shift\(448) & (!\key_debounce|shift\(404) & !\key_debounce|shift\(400)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(446),
	datab => \key_debounce|ALT_INV_shift\(448),
	datac => \key_debounce|ALT_INV_shift\(404),
	datad => \key_debounce|ALT_INV_shift\(400),
	datae => \key_debounce|ALT_INV_shift\(402),
	dataf => \key_debounce|ALT_INV_shift\(450),
	combout => \key_debounce|is_LOW~30_combout\);

-- Location: LABCELL_X81_Y15_N12
\key_debounce|is_LOW~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~28_combout\ = ( !\key_debounce|shift\(386) & ( !\key_debounce|shift\(384) & ( (!\key_debounce|shift\(304) & (!\key_debounce|shift\(302) & (!\key_debounce|shift\(300) & !\key_debounce|shift\(382)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(304),
	datab => \key_debounce|ALT_INV_shift\(302),
	datac => \key_debounce|ALT_INV_shift\(300),
	datad => \key_debounce|ALT_INV_shift\(382),
	datae => \key_debounce|ALT_INV_shift\(386),
	dataf => \key_debounce|ALT_INV_shift\(384),
	combout => \key_debounce|is_LOW~28_combout\);

-- Location: LABCELL_X81_Y15_N36
\key_debounce|is_LOW~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~27_combout\ = ( !\key_debounce|shift\(292) & ( !\key_debounce|shift\(294) & ( (!\key_debounce|shift\(298) & (!\key_debounce|shift\(288) & (!\key_debounce|shift\(290) & !\key_debounce|shift\(296)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(298),
	datab => \key_debounce|ALT_INV_shift\(288),
	datac => \key_debounce|ALT_INV_shift\(290),
	datad => \key_debounce|ALT_INV_shift\(296),
	datae => \key_debounce|ALT_INV_shift\(292),
	dataf => \key_debounce|ALT_INV_shift\(294),
	combout => \key_debounce|is_LOW~27_combout\);

-- Location: MLABCELL_X87_Y15_N3
\key_debounce|shift[481]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[481]~feeder_combout\ = \key_debounce|shift\(480)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(480),
	combout => \key_debounce|shift[481]~feeder_combout\);

-- Location: FF_X87_Y15_N5
\key_debounce|shift[481]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[481]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(481));

-- Location: MLABCELL_X84_Y17_N57
\key_debounce|shift[482]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[482]~feeder_combout\ = \key_debounce|shift\(481)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(481),
	combout => \key_debounce|shift[482]~feeder_combout\);

-- Location: FF_X84_Y17_N59
\key_debounce|shift[482]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[482]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(482));

-- Location: MLABCELL_X84_Y17_N54
\key_debounce|shift[483]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[483]~feeder_combout\ = \key_debounce|shift\(482)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(482),
	combout => \key_debounce|shift[483]~feeder_combout\);

-- Location: FF_X84_Y17_N56
\key_debounce|shift[483]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[483]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(483));

-- Location: MLABCELL_X84_Y17_N48
\key_debounce|shift[484]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[484]~feeder_combout\ = \key_debounce|shift\(483)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(483),
	combout => \key_debounce|shift[484]~feeder_combout\);

-- Location: FF_X84_Y17_N50
\key_debounce|shift[484]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[484]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(484));

-- Location: MLABCELL_X84_Y17_N45
\key_debounce|shift[485]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[485]~feeder_combout\ = \key_debounce|shift\(484)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(484),
	combout => \key_debounce|shift[485]~feeder_combout\);

-- Location: FF_X84_Y17_N47
\key_debounce|shift[485]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[485]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(485));

-- Location: MLABCELL_X84_Y17_N42
\key_debounce|shift[486]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[486]~feeder_combout\ = \key_debounce|shift\(485)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(485),
	combout => \key_debounce|shift[486]~feeder_combout\);

-- Location: FF_X84_Y17_N44
\key_debounce|shift[486]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[486]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(486));

-- Location: MLABCELL_X84_Y17_N9
\key_debounce|shift[487]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[487]~feeder_combout\ = \key_debounce|shift\(486)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(486),
	combout => \key_debounce|shift[487]~feeder_combout\);

-- Location: FF_X84_Y17_N11
\key_debounce|shift[487]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[487]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(487));

-- Location: MLABCELL_X87_Y15_N18
\key_debounce|shift[488]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[488]~feeder_combout\ = \key_debounce|shift\(487)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(487),
	combout => \key_debounce|shift[488]~feeder_combout\);

-- Location: FF_X87_Y15_N20
\key_debounce|shift[488]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[488]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(488));

-- Location: MLABCELL_X84_Y17_N6
\key_debounce|shift[489]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[489]~feeder_combout\ = \key_debounce|shift\(488)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(488),
	combout => \key_debounce|shift[489]~feeder_combout\);

-- Location: FF_X84_Y17_N8
\key_debounce|shift[489]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[489]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(489));

-- Location: MLABCELL_X87_Y15_N0
\key_debounce|shift[490]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[490]~feeder_combout\ = \key_debounce|shift\(489)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(489),
	combout => \key_debounce|shift[490]~feeder_combout\);

-- Location: FF_X87_Y15_N2
\key_debounce|shift[490]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[490]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(490));

-- Location: LABCELL_X83_Y13_N12
\key_debounce|shift[491]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[491]~feeder_combout\ = \key_debounce|shift\(490)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(490),
	combout => \key_debounce|shift[491]~feeder_combout\);

-- Location: FF_X83_Y13_N14
\key_debounce|shift[491]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[491]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(491));

-- Location: MLABCELL_X87_Y15_N30
\key_debounce|shift[492]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[492]~feeder_combout\ = \key_debounce|shift\(491)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \key_debounce|ALT_INV_shift\(491),
	combout => \key_debounce|shift[492]~feeder_combout\);

-- Location: FF_X87_Y15_N32
\key_debounce|shift[492]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[492]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(492));

-- Location: MLABCELL_X87_Y15_N24
\key_debounce|shift[493]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[493]~feeder_combout\ = \key_debounce|shift\(492)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(492),
	combout => \key_debounce|shift[493]~feeder_combout\);

-- Location: FF_X87_Y15_N26
\key_debounce|shift[493]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[493]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(493));

-- Location: MLABCELL_X87_Y15_N9
\key_debounce|shift[494]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[494]~feeder_combout\ = \key_debounce|shift\(493)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(493),
	combout => \key_debounce|shift[494]~feeder_combout\);

-- Location: FF_X87_Y15_N11
\key_debounce|shift[494]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[494]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(494));

-- Location: MLABCELL_X87_Y17_N6
\key_debounce|shift[495]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[495]~feeder_combout\ = ( \key_debounce|shift\(494) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \key_debounce|ALT_INV_shift\(494),
	combout => \key_debounce|shift[495]~feeder_combout\);

-- Location: FF_X87_Y17_N8
\key_debounce|shift[495]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[495]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(495));

-- Location: MLABCELL_X84_Y17_N3
\key_debounce|shift[496]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[496]~feeder_combout\ = \key_debounce|shift\(495)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(495),
	combout => \key_debounce|shift[496]~feeder_combout\);

-- Location: FF_X84_Y17_N5
\key_debounce|shift[496]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[496]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(496));

-- Location: MLABCELL_X84_Y17_N33
\key_debounce|shift[497]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[497]~feeder_combout\ = \key_debounce|shift\(496)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(496),
	combout => \key_debounce|shift[497]~feeder_combout\);

-- Location: FF_X84_Y17_N35
\key_debounce|shift[497]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[497]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(497));

-- Location: MLABCELL_X87_Y15_N21
\key_debounce|shift[498]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[498]~feeder_combout\ = \key_debounce|shift\(497)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(497),
	combout => \key_debounce|shift[498]~feeder_combout\);

-- Location: FF_X87_Y15_N23
\key_debounce|shift[498]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[498]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(498));

-- Location: MLABCELL_X87_Y15_N15
\key_debounce|shift[499]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|shift[499]~feeder_combout\ = \key_debounce|shift\(498)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(498),
	combout => \key_debounce|shift[499]~feeder_combout\);

-- Location: FF_X87_Y15_N17
\key_debounce|shift[499]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|shift[499]~feeder_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|shift\(499));

-- Location: MLABCELL_X87_Y15_N48
\key_debounce|is_LOW~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~31_combout\ = ( !\key_debounce|shift\(492) & ( !\key_debounce|shift\(499) & ( (!\key_debounce|shift\(5) & (!\key_debounce|shift\(494) & (!\key_debounce|shift\(442) & !\key_debounce|shift\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(5),
	datab => \key_debounce|ALT_INV_shift\(494),
	datac => \key_debounce|ALT_INV_shift\(442),
	datad => \key_debounce|ALT_INV_shift\(2),
	datae => \key_debounce|ALT_INV_shift\(492),
	dataf => \key_debounce|ALT_INV_shift\(499),
	combout => \key_debounce|is_LOW~31_combout\);

-- Location: LABCELL_X81_Y15_N24
\key_debounce|is_LOW~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~33_combout\ = ( \key_debounce|is_LOW~27_combout\ & ( \key_debounce|is_LOW~31_combout\ & ( (\key_debounce|is_LOW~32_combout\ & (\key_debounce|is_LOW~29_combout\ & (\key_debounce|is_LOW~30_combout\ & \key_debounce|is_LOW~28_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~32_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~29_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~30_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~28_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~27_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~31_combout\,
	combout => \key_debounce|is_LOW~33_combout\);

-- Location: LABCELL_X79_Y11_N48
\key_debounce|is_LOW~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~34_combout\ = ( !\key_debounce|shift\(64) & ( !\key_debounce|shift\(68) & ( (!\key_debounce|shift\(72) & (!\key_debounce|shift\(66) & (!\key_debounce|shift\(70) & !\key_debounce|shift\(74)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(72),
	datab => \key_debounce|ALT_INV_shift\(66),
	datac => \key_debounce|ALT_INV_shift\(70),
	datad => \key_debounce|ALT_INV_shift\(74),
	datae => \key_debounce|ALT_INV_shift\(64),
	dataf => \key_debounce|ALT_INV_shift\(68),
	combout => \key_debounce|is_LOW~34_combout\);

-- Location: MLABCELL_X82_Y11_N24
\key_debounce|is_LOW~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~36_combout\ = ( !\key_debounce|shift\(98) & ( !\key_debounce|shift\(94) & ( (!\key_debounce|shift\(96) & (!\key_debounce|shift\(88) & (!\key_debounce|shift\(90) & !\key_debounce|shift\(92)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(96),
	datab => \key_debounce|ALT_INV_shift\(88),
	datac => \key_debounce|ALT_INV_shift\(90),
	datad => \key_debounce|ALT_INV_shift\(92),
	datae => \key_debounce|ALT_INV_shift\(98),
	dataf => \key_debounce|ALT_INV_shift\(94),
	combout => \key_debounce|is_LOW~36_combout\);

-- Location: LABCELL_X80_Y14_N24
\key_debounce|is_LOW~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~37_combout\ = ( !\key_debounce|shift\(256) & ( !\key_debounce|shift\(252) & ( (!\key_debounce|shift\(260) & (!\key_debounce|shift\(258) & (!\key_debounce|shift\(262) & !\key_debounce|shift\(100)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(260),
	datab => \key_debounce|ALT_INV_shift\(258),
	datac => \key_debounce|ALT_INV_shift\(262),
	datad => \key_debounce|ALT_INV_shift\(100),
	datae => \key_debounce|ALT_INV_shift\(256),
	dataf => \key_debounce|ALT_INV_shift\(252),
	combout => \key_debounce|is_LOW~37_combout\);

-- Location: MLABCELL_X82_Y11_N48
\key_debounce|is_LOW~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~35_combout\ = ( !\key_debounce|shift\(86) & ( !\key_debounce|shift\(80) & ( (!\key_debounce|shift\(78) & (!\key_debounce|shift\(84) & (!\key_debounce|shift\(82) & !\key_debounce|shift\(76)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(78),
	datab => \key_debounce|ALT_INV_shift\(84),
	datac => \key_debounce|ALT_INV_shift\(82),
	datad => \key_debounce|ALT_INV_shift\(76),
	datae => \key_debounce|ALT_INV_shift\(86),
	dataf => \key_debounce|ALT_INV_shift\(80),
	combout => \key_debounce|is_LOW~35_combout\);

-- Location: LABCELL_X79_Y14_N54
\key_debounce|is_LOW~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~39_combout\ = ( !\key_debounce|shift\(268) & ( !\key_debounce|shift\(274) & ( (!\key_debounce|shift\(270) & (!\key_debounce|shift\(264) & (!\key_debounce|shift\(266) & !\key_debounce|shift\(272)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(270),
	datab => \key_debounce|ALT_INV_shift\(264),
	datac => \key_debounce|ALT_INV_shift\(266),
	datad => \key_debounce|ALT_INV_shift\(272),
	datae => \key_debounce|ALT_INV_shift\(268),
	dataf => \key_debounce|ALT_INV_shift\(274),
	combout => \key_debounce|is_LOW~39_combout\);

-- Location: MLABCELL_X78_Y14_N24
\key_debounce|is_LOW~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~38_combout\ = ( !\key_debounce|shift\(276) & ( !\key_debounce|shift\(280) & ( (!\key_debounce|shift\(282) & (!\key_debounce|shift\(284) & (!\key_debounce|shift\(286) & !\key_debounce|shift\(278)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(282),
	datab => \key_debounce|ALT_INV_shift\(284),
	datac => \key_debounce|ALT_INV_shift\(286),
	datad => \key_debounce|ALT_INV_shift\(278),
	datae => \key_debounce|ALT_INV_shift\(276),
	dataf => \key_debounce|ALT_INV_shift\(280),
	combout => \key_debounce|is_LOW~38_combout\);

-- Location: LABCELL_X79_Y11_N54
\key_debounce|is_LOW~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~40_combout\ = ( \key_debounce|is_LOW~39_combout\ & ( \key_debounce|is_LOW~38_combout\ & ( (\key_debounce|is_LOW~34_combout\ & (\key_debounce|is_LOW~36_combout\ & (\key_debounce|is_LOW~37_combout\ & \key_debounce|is_LOW~35_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~34_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~36_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~37_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~35_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~39_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~38_combout\,
	combout => \key_debounce|is_LOW~40_combout\);

-- Location: MLABCELL_X82_Y14_N36
\key_debounce|is_LOW~55\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~55_combout\ = ( !\key_debounce|shift\(187) & ( !\key_debounce|shift\(191) & ( (!\key_debounce|shift\(175) & (!\key_debounce|shift\(183) & (!\key_debounce|shift\(171) & !\key_debounce|shift\(179)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(175),
	datab => \key_debounce|ALT_INV_shift\(183),
	datac => \key_debounce|ALT_INV_shift\(171),
	datad => \key_debounce|ALT_INV_shift\(179),
	datae => \key_debounce|ALT_INV_shift\(187),
	dataf => \key_debounce|ALT_INV_shift\(191),
	combout => \key_debounce|is_LOW~55_combout\);

-- Location: MLABCELL_X84_Y13_N24
\key_debounce|is_LOW~56\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~56_combout\ = ( !\key_debounce|shift\(203) & ( !\key_debounce|shift\(195) & ( (!\key_debounce|shift\(199) & (!\key_debounce|shift\(207) & (!\key_debounce|shift\(215) & !\key_debounce|shift\(211)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(199),
	datab => \key_debounce|ALT_INV_shift\(207),
	datac => \key_debounce|ALT_INV_shift\(215),
	datad => \key_debounce|ALT_INV_shift\(211),
	datae => \key_debounce|ALT_INV_shift\(203),
	dataf => \key_debounce|ALT_INV_shift\(195),
	combout => \key_debounce|is_LOW~56_combout\);

-- Location: MLABCELL_X82_Y14_N18
\key_debounce|is_LOW~59\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~59_combout\ = ( !\key_debounce|shift\(291) & ( !\key_debounce|shift\(247) & ( (!\key_debounce|shift\(243) & (!\key_debounce|shift\(283) & (!\key_debounce|shift\(267) & !\key_debounce|shift\(275)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(243),
	datab => \key_debounce|ALT_INV_shift\(283),
	datac => \key_debounce|ALT_INV_shift\(267),
	datad => \key_debounce|ALT_INV_shift\(275),
	datae => \key_debounce|ALT_INV_shift\(291),
	dataf => \key_debounce|ALT_INV_shift\(247),
	combout => \key_debounce|is_LOW~59_combout\);

-- Location: MLABCELL_X82_Y14_N12
\key_debounce|is_LOW~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~57_combout\ = ( !\key_debounce|shift\(223) & ( !\key_debounce|shift\(219) & ( (!\key_debounce|shift\(239) & (!\key_debounce|shift\(231) & (!\key_debounce|shift\(227) & !\key_debounce|shift\(235)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(239),
	datab => \key_debounce|ALT_INV_shift\(231),
	datac => \key_debounce|ALT_INV_shift\(227),
	datad => \key_debounce|ALT_INV_shift\(235),
	datae => \key_debounce|ALT_INV_shift\(223),
	dataf => \key_debounce|ALT_INV_shift\(219),
	combout => \key_debounce|is_LOW~57_combout\);

-- Location: LABCELL_X83_Y16_N24
\key_debounce|is_LOW~58\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~58_combout\ = ( !\key_debounce|shift\(303) & ( !\key_debounce|shift\(315) & ( (!\key_debounce|shift\(299) & (!\key_debounce|shift\(307) & (!\key_debounce|shift\(311) & !\key_debounce|shift\(295)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(299),
	datab => \key_debounce|ALT_INV_shift\(307),
	datac => \key_debounce|ALT_INV_shift\(311),
	datad => \key_debounce|ALT_INV_shift\(295),
	datae => \key_debounce|ALT_INV_shift\(303),
	dataf => \key_debounce|ALT_INV_shift\(315),
	combout => \key_debounce|is_LOW~58_combout\);

-- Location: LABCELL_X81_Y13_N48
\key_debounce|is_LOW~54\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~54_combout\ = ( !\key_debounce|shift\(167) & ( !\key_debounce|shift\(147) & ( (!\key_debounce|shift\(155) & (!\key_debounce|shift\(151) & (!\key_debounce|shift\(159) & !\key_debounce|shift\(163)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(155),
	datab => \key_debounce|ALT_INV_shift\(151),
	datac => \key_debounce|ALT_INV_shift\(159),
	datad => \key_debounce|ALT_INV_shift\(163),
	datae => \key_debounce|ALT_INV_shift\(167),
	dataf => \key_debounce|ALT_INV_shift\(147),
	combout => \key_debounce|is_LOW~54_combout\);

-- Location: MLABCELL_X82_Y14_N24
\key_debounce|is_LOW~60\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~60_combout\ = ( \key_debounce|is_LOW~58_combout\ & ( \key_debounce|is_LOW~54_combout\ & ( (\key_debounce|is_LOW~55_combout\ & (\key_debounce|is_LOW~56_combout\ & (\key_debounce|is_LOW~59_combout\ & \key_debounce|is_LOW~57_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~55_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~56_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~59_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~57_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~58_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~54_combout\,
	combout => \key_debounce|is_LOW~60_combout\);

-- Location: LABCELL_X81_Y11_N3
\key_debounce|is_LOW~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~41_combout\ = ( !\key_debounce|shift\(475) & ( (!\key_debounce|shift\(491) & (!\key_debounce|shift\(251) & (!\key_debounce|shift\(443) & !\key_debounce|shift\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(491),
	datab => \key_debounce|ALT_INV_shift\(251),
	datac => \key_debounce|ALT_INV_shift\(443),
	datad => \key_debounce|ALT_INV_shift\(1),
	dataf => \key_debounce|ALT_INV_shift\(475),
	combout => \key_debounce|is_LOW~41_combout\);

-- Location: MLABCELL_X84_Y10_N21
\key_debounce|is_LOW~42\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~42_combout\ = ( !\key_debounce|shift\(27) & ( (!\key_debounce|shift\(59) & (!\key_debounce|shift\(43) & (!\key_debounce|shift\(51) & !\key_debounce|shift\(35)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(59),
	datab => \key_debounce|ALT_INV_shift\(43),
	datac => \key_debounce|ALT_INV_shift\(51),
	datad => \key_debounce|ALT_INV_shift\(35),
	dataf => \key_debounce|ALT_INV_shift\(27),
	combout => \key_debounce|is_LOW~42_combout\);

-- Location: LABCELL_X81_Y11_N18
\key_debounce|is_LOW~43\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~43_combout\ = ( !\key_debounce|shift\(67) & ( !\key_debounce|shift\(87) & ( (!\key_debounce|shift\(91) & (!\key_debounce|shift\(83) & (!\key_debounce|shift\(75) & !\key_debounce|shift\(95)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(91),
	datab => \key_debounce|ALT_INV_shift\(83),
	datac => \key_debounce|ALT_INV_shift\(75),
	datad => \key_debounce|ALT_INV_shift\(95),
	datae => \key_debounce|ALT_INV_shift\(67),
	dataf => \key_debounce|ALT_INV_shift\(87),
	combout => \key_debounce|is_LOW~43_combout\);

-- Location: LABCELL_X80_Y13_N18
\key_debounce|is_LOW~44\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~44_combout\ = ( !\key_debounce|shift\(127) & ( !\key_debounce|shift\(131) & ( (!\key_debounce|shift\(139) & (!\key_debounce|shift\(123) & (!\key_debounce|shift\(135) & !\key_debounce|shift\(143)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(139),
	datab => \key_debounce|ALT_INV_shift\(123),
	datac => \key_debounce|ALT_INV_shift\(135),
	datad => \key_debounce|ALT_INV_shift\(143),
	datae => \key_debounce|ALT_INV_shift\(127),
	dataf => \key_debounce|ALT_INV_shift\(131),
	combout => \key_debounce|is_LOW~44_combout\);

-- Location: LABCELL_X80_Y11_N45
\key_debounce|is_LOW~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~45_combout\ = ( !\key_debounce|shift\(111) & ( (!\key_debounce|shift\(115) & (!\key_debounce|shift\(119) & (!\key_debounce|shift\(107) & !\key_debounce|shift\(103)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(115),
	datab => \key_debounce|ALT_INV_shift\(119),
	datac => \key_debounce|ALT_INV_shift\(107),
	datad => \key_debounce|ALT_INV_shift\(103),
	dataf => \key_debounce|ALT_INV_shift\(111),
	combout => \key_debounce|is_LOW~45_combout\);

-- Location: LABCELL_X81_Y11_N54
\key_debounce|is_LOW~46\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~46_combout\ = ( !\key_debounce|shift\(99) & ( \key_debounce|is_LOW~45_combout\ & ( (\key_debounce|is_LOW~41_combout\ & (\key_debounce|is_LOW~42_combout\ & (\key_debounce|is_LOW~43_combout\ & \key_debounce|is_LOW~44_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~41_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~42_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~43_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~44_combout\,
	datae => \key_debounce|ALT_INV_shift\(99),
	dataf => \key_debounce|ALT_INV_is_LOW~45_combout\,
	combout => \key_debounce|is_LOW~46_combout\);

-- Location: MLABCELL_X82_Y17_N48
\key_debounce|is_LOW~50\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~50_combout\ = ( !\key_debounce|shift\(419) & ( !\key_debounce|shift\(423) & ( (!\key_debounce|shift\(411) & (!\key_debounce|shift\(415) & (!\key_debounce|shift\(427) & !\key_debounce|shift\(407)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(411),
	datab => \key_debounce|ALT_INV_shift\(415),
	datac => \key_debounce|ALT_INV_shift\(427),
	datad => \key_debounce|ALT_INV_shift\(407),
	datae => \key_debounce|ALT_INV_shift\(419),
	dataf => \key_debounce|ALT_INV_shift\(423),
	combout => \key_debounce|is_LOW~50_combout\);

-- Location: LABCELL_X81_Y16_N24
\key_debounce|is_LOW~47\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~47_combout\ = ( !\key_debounce|shift\(319) & ( !\key_debounce|shift\(327) & ( (!\key_debounce|shift\(331) & (!\key_debounce|shift\(335) & (!\key_debounce|shift\(323) & !\key_debounce|shift\(339)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(331),
	datab => \key_debounce|ALT_INV_shift\(335),
	datac => \key_debounce|ALT_INV_shift\(323),
	datad => \key_debounce|ALT_INV_shift\(339),
	datae => \key_debounce|ALT_INV_shift\(319),
	dataf => \key_debounce|ALT_INV_shift\(327),
	combout => \key_debounce|is_LOW~47_combout\);

-- Location: LABCELL_X79_Y15_N54
\key_debounce|is_LOW~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~49_combout\ = ( !\key_debounce|shift\(395) & ( !\key_debounce|shift\(387) & ( (!\key_debounce|shift\(403) & (!\key_debounce|shift\(367) & (!\key_debounce|shift\(371) & !\key_debounce|shift\(375)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(403),
	datab => \key_debounce|ALT_INV_shift\(367),
	datac => \key_debounce|ALT_INV_shift\(371),
	datad => \key_debounce|ALT_INV_shift\(375),
	datae => \key_debounce|ALT_INV_shift\(395),
	dataf => \key_debounce|ALT_INV_shift\(387),
	combout => \key_debounce|is_LOW~49_combout\);

-- Location: MLABCELL_X84_Y16_N54
\key_debounce|is_LOW~52\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~52_combout\ = ( !\key_debounce|shift\(435) & ( !\key_debounce|shift\(459) & ( (!\key_debounce|shift\(451) & (!\key_debounce|shift\(431) & (!\key_debounce|shift\(455) & !\key_debounce|shift\(439)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(451),
	datab => \key_debounce|ALT_INV_shift\(431),
	datac => \key_debounce|ALT_INV_shift\(455),
	datad => \key_debounce|ALT_INV_shift\(439),
	datae => \key_debounce|ALT_INV_shift\(435),
	dataf => \key_debounce|ALT_INV_shift\(459),
	combout => \key_debounce|is_LOW~52_combout\);

-- Location: LABCELL_X79_Y15_N48
\key_debounce|is_LOW~48\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~48_combout\ = ( !\key_debounce|shift\(351) & ( !\key_debounce|shift\(363) & ( (!\key_debounce|shift\(355) & (!\key_debounce|shift\(359) & (!\key_debounce|shift\(347) & !\key_debounce|shift\(343)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(355),
	datab => \key_debounce|ALT_INV_shift\(359),
	datac => \key_debounce|ALT_INV_shift\(347),
	datad => \key_debounce|ALT_INV_shift\(343),
	datae => \key_debounce|ALT_INV_shift\(351),
	dataf => \key_debounce|ALT_INV_shift\(363),
	combout => \key_debounce|is_LOW~48_combout\);

-- Location: LABCELL_X85_Y17_N24
\key_debounce|is_LOW~51\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~51_combout\ = ( !\key_debounce|shift\(467) & ( !\key_debounce|shift\(495) & ( (!\key_debounce|shift\(463) & (!\key_debounce|shift\(487) & (!\key_debounce|shift\(483) & !\key_debounce|shift\(471)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(463),
	datab => \key_debounce|ALT_INV_shift\(487),
	datac => \key_debounce|ALT_INV_shift\(483),
	datad => \key_debounce|ALT_INV_shift\(471),
	datae => \key_debounce|ALT_INV_shift\(467),
	dataf => \key_debounce|ALT_INV_shift\(495),
	combout => \key_debounce|is_LOW~51_combout\);

-- Location: MLABCELL_X82_Y16_N30
\key_debounce|is_LOW~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~53_combout\ = ( \key_debounce|is_LOW~48_combout\ & ( \key_debounce|is_LOW~51_combout\ & ( (\key_debounce|is_LOW~50_combout\ & (\key_debounce|is_LOW~47_combout\ & (\key_debounce|is_LOW~49_combout\ & \key_debounce|is_LOW~52_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~50_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~47_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~49_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~52_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~48_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~51_combout\,
	combout => \key_debounce|is_LOW~53_combout\);

-- Location: MLABCELL_X82_Y12_N54
\key_debounce|is_LOW~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~61_combout\ = ( \key_debounce|is_LOW~46_combout\ & ( \key_debounce|is_LOW~53_combout\ & ( (\key_debounce|is_LOW~26_combout\ & (\key_debounce|is_LOW~33_combout\ & (\key_debounce|is_LOW~40_combout\ & \key_debounce|is_LOW~60_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~26_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~33_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~40_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~60_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~46_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~53_combout\,
	combout => \key_debounce|is_LOW~61_combout\);

-- Location: LABCELL_X80_Y14_N33
\key_debounce|output_deb~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~16_combout\ = ( \key_debounce|shift\(245) & ( (\key_debounce|shift\(249) & (\key_debounce|shift\(237) & (\key_debounce|shift\(259) & \key_debounce|shift\(241)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(249),
	datab => \key_debounce|ALT_INV_shift\(237),
	datac => \key_debounce|ALT_INV_shift\(259),
	datad => \key_debounce|ALT_INV_shift\(241),
	dataf => \key_debounce|ALT_INV_shift\(245),
	combout => \key_debounce|output_deb~16_combout\);

-- Location: LABCELL_X81_Y16_N57
\key_debounce|output_deb~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~17_combout\ = ( \key_debounce|shift\(329) & ( (\key_debounce|shift\(321) & (\key_debounce|shift\(313) & (\key_debounce|shift\(325) & \key_debounce|shift\(317)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(321),
	datab => \key_debounce|ALT_INV_shift\(313),
	datac => \key_debounce|ALT_INV_shift\(325),
	datad => \key_debounce|ALT_INV_shift\(317),
	dataf => \key_debounce|ALT_INV_shift\(329),
	combout => \key_debounce|output_deb~17_combout\);

-- Location: MLABCELL_X78_Y14_N9
\key_debounce|output_deb~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~18_combout\ = ( \key_debounce|shift\(301) & ( (\key_debounce|shift\(279) & (\key_debounce|shift\(271) & (\key_debounce|shift\(287) & \key_debounce|shift\(305)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(279),
	datab => \key_debounce|ALT_INV_shift\(271),
	datac => \key_debounce|ALT_INV_shift\(287),
	datad => \key_debounce|ALT_INV_shift\(305),
	dataf => \key_debounce|ALT_INV_shift\(301),
	combout => \key_debounce|output_deb~18_combout\);

-- Location: LABCELL_X80_Y14_N0
\key_debounce|output_deb~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~19_combout\ = ( \key_debounce|shift\(309) & ( \key_debounce|output_deb~18_combout\ & ( (\key_debounce|output_deb~16_combout\ & (\key_debounce|shift\(233) & (\key_debounce|output_deb~17_combout\ & \key_debounce|shift\(263)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~16_combout\,
	datab => \key_debounce|ALT_INV_shift\(233),
	datac => \key_debounce|ALT_INV_output_deb~17_combout\,
	datad => \key_debounce|ALT_INV_shift\(263),
	datae => \key_debounce|ALT_INV_shift\(309),
	dataf => \key_debounce|ALT_INV_output_deb~18_combout\,
	combout => \key_debounce|output_deb~19_combout\);

-- Location: LABCELL_X81_Y12_N24
\key_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~1_combout\ = ( \key_debounce|shift\(55) & ( \key_debounce|shift\(47) & ( (\key_debounce|shift\(63) & (\key_debounce|shift\(23) & (\key_debounce|shift\(39) & \key_debounce|shift\(31)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(63),
	datab => \key_debounce|ALT_INV_shift\(23),
	datac => \key_debounce|ALT_INV_shift\(39),
	datad => \key_debounce|ALT_INV_shift\(31),
	datae => \key_debounce|ALT_INV_shift\(55),
	dataf => \key_debounce|ALT_INV_shift\(47),
	combout => \key_debounce|output_deb~1_combout\);

-- Location: LABCELL_X81_Y12_N0
\key_debounce|output_deb~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~4_combout\ = ( \key_debounce|shift\(133) & ( (\key_debounce|shift\(117) & (\key_debounce|shift\(125) & (\key_debounce|shift\(121) & \key_debounce|shift\(129)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(117),
	datab => \key_debounce|ALT_INV_shift\(125),
	datac => \key_debounce|ALT_INV_shift\(121),
	datad => \key_debounce|ALT_INV_shift\(129),
	dataf => \key_debounce|ALT_INV_shift\(133),
	combout => \key_debounce|output_deb~4_combout\);

-- Location: MLABCELL_X82_Y13_N36
\key_debounce|output_deb~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~3_combout\ = ( \key_debounce|shift\(137) & ( \key_debounce|shift\(157) & ( (\key_debounce|shift\(141) & (\key_debounce|shift\(149) & (\key_debounce|shift\(145) & \key_debounce|shift\(153)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(141),
	datab => \key_debounce|ALT_INV_shift\(149),
	datac => \key_debounce|ALT_INV_shift\(145),
	datad => \key_debounce|ALT_INV_shift\(153),
	datae => \key_debounce|ALT_INV_shift\(137),
	dataf => \key_debounce|ALT_INV_shift\(157),
	combout => \key_debounce|output_deb~3_combout\);

-- Location: LABCELL_X79_Y10_N42
\key_debounce|output_deb~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~2_combout\ = ( \key_debounce|shift\(71) & ( \key_debounce|shift\(79) & ( (\key_debounce|shift\(97) & (\key_debounce|shift\(105) & (\key_debounce|shift\(101) & \key_debounce|shift\(109)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(97),
	datab => \key_debounce|ALT_INV_shift\(105),
	datac => \key_debounce|ALT_INV_shift\(101),
	datad => \key_debounce|ALT_INV_shift\(109),
	datae => \key_debounce|ALT_INV_shift\(71),
	dataf => \key_debounce|ALT_INV_shift\(79),
	combout => \key_debounce|output_deb~2_combout\);

-- Location: LABCELL_X81_Y12_N18
\key_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~0_combout\ = ( \key_debounce|shift\(7) & ( (\key_debounce|shift\(19) & (\key_debounce|shift\(11) & \key_debounce|shift\(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \key_debounce|ALT_INV_shift\(19),
	datac => \key_debounce|ALT_INV_shift\(11),
	datad => \key_debounce|ALT_INV_shift\(15),
	dataf => \key_debounce|ALT_INV_shift\(7),
	combout => \key_debounce|output_deb~0_combout\);

-- Location: LABCELL_X81_Y12_N6
\key_debounce|output_deb~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~5_combout\ = ( \key_debounce|output_deb~2_combout\ & ( \key_debounce|output_deb~0_combout\ & ( (\key_debounce|output_deb~1_combout\ & (\key_debounce|shift\(113) & (\key_debounce|output_deb~4_combout\ & 
-- \key_debounce|output_deb~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~1_combout\,
	datab => \key_debounce|ALT_INV_shift\(113),
	datac => \key_debounce|ALT_INV_output_deb~4_combout\,
	datad => \key_debounce|ALT_INV_output_deb~3_combout\,
	datae => \key_debounce|ALT_INV_output_deb~2_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~0_combout\,
	combout => \key_debounce|output_deb~5_combout\);

-- Location: LABCELL_X83_Y13_N36
\key_debounce|output_deb~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~15_combout\ = ( \key_debounce|shift\(229) & ( \key_debounce|shift\(209) & ( (\key_debounce|shift\(225) & (\key_debounce|shift\(213) & (\key_debounce|shift\(217) & \key_debounce|shift\(221)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(225),
	datab => \key_debounce|ALT_INV_shift\(213),
	datac => \key_debounce|ALT_INV_shift\(217),
	datad => \key_debounce|ALT_INV_shift\(221),
	datae => \key_debounce|ALT_INV_shift\(229),
	dataf => \key_debounce|ALT_INV_shift\(209),
	combout => \key_debounce|output_deb~15_combout\);

-- Location: LABCELL_X81_Y17_N36
\key_debounce|output_deb~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~6_combout\ = ( \key_debounce|shift\(353) & ( \key_debounce|shift\(345) & ( (\key_debounce|shift\(333) & (\key_debounce|shift\(337) & (\key_debounce|shift\(349) & \key_debounce|shift\(341)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(333),
	datab => \key_debounce|ALT_INV_shift\(337),
	datac => \key_debounce|ALT_INV_shift\(349),
	datad => \key_debounce|ALT_INV_shift\(341),
	datae => \key_debounce|ALT_INV_shift\(353),
	dataf => \key_debounce|ALT_INV_shift\(345),
	combout => \key_debounce|output_deb~6_combout\);

-- Location: LABCELL_X83_Y17_N54
\key_debounce|output_deb~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~9_combout\ = ( \key_debounce|shift\(437) & ( \key_debounce|shift\(425) & ( (\key_debounce|shift\(433) & (\key_debounce|shift\(429) & (\key_debounce|shift\(421) & \key_debounce|shift\(417)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(433),
	datab => \key_debounce|ALT_INV_shift\(429),
	datac => \key_debounce|ALT_INV_shift\(421),
	datad => \key_debounce|ALT_INV_shift\(417),
	datae => \key_debounce|ALT_INV_shift\(437),
	dataf => \key_debounce|ALT_INV_shift\(425),
	combout => \key_debounce|output_deb~9_combout\);

-- Location: MLABCELL_X78_Y15_N36
\key_debounce|output_deb~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~7_combout\ = ( \key_debounce|shift\(377) & ( \key_debounce|shift\(361) & ( (\key_debounce|shift\(357) & (\key_debounce|shift\(369) & (\key_debounce|shift\(373) & \key_debounce|shift\(365)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(357),
	datab => \key_debounce|ALT_INV_shift\(369),
	datac => \key_debounce|ALT_INV_shift\(373),
	datad => \key_debounce|ALT_INV_shift\(365),
	datae => \key_debounce|ALT_INV_shift\(377),
	dataf => \key_debounce|ALT_INV_shift\(361),
	combout => \key_debounce|output_deb~7_combout\);

-- Location: LABCELL_X85_Y15_N12
\key_debounce|output_deb~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~8_combout\ = ( \key_debounce|shift\(413) & ( \key_debounce|shift\(409) & ( (\key_debounce|shift\(399) & (\key_debounce|shift\(405) & (\key_debounce|shift\(383) & \key_debounce|shift\(391)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(399),
	datab => \key_debounce|ALT_INV_shift\(405),
	datac => \key_debounce|ALT_INV_shift\(383),
	datad => \key_debounce|ALT_INV_shift\(391),
	datae => \key_debounce|ALT_INV_shift\(413),
	dataf => \key_debounce|ALT_INV_shift\(409),
	combout => \key_debounce|output_deb~8_combout\);

-- Location: LABCELL_X85_Y18_N12
\key_debounce|output_deb~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~11_combout\ = ( \key_debounce|shift\(447) & ( \key_debounce|shift\(465) & ( (\key_debounce|shift\(469) & (\key_debounce|shift\(461) & (\key_debounce|shift\(441) & \key_debounce|shift\(457)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(469),
	datab => \key_debounce|ALT_INV_shift\(461),
	datac => \key_debounce|ALT_INV_shift\(441),
	datad => \key_debounce|ALT_INV_shift\(457),
	datae => \key_debounce|ALT_INV_shift\(447),
	dataf => \key_debounce|ALT_INV_shift\(465),
	combout => \key_debounce|output_deb~11_combout\);

-- Location: MLABCELL_X84_Y17_N36
\key_debounce|output_deb~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~10_combout\ = ( \key_debounce|shift\(3) & ( \key_debounce|shift\(473) & ( (\key_debounce|shift\(479) & (\key_debounce|shift\(489) & (\key_debounce|shift\(497) & \key_debounce|shift\(485)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(479),
	datab => \key_debounce|ALT_INV_shift\(489),
	datac => \key_debounce|ALT_INV_shift\(497),
	datad => \key_debounce|ALT_INV_shift\(485),
	datae => \key_debounce|ALT_INV_shift\(3),
	dataf => \key_debounce|ALT_INV_shift\(473),
	combout => \key_debounce|output_deb~10_combout\);

-- Location: LABCELL_X85_Y17_N6
\key_debounce|output_deb~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~12_combout\ = ( \key_debounce|output_deb~11_combout\ & ( \key_debounce|output_deb~10_combout\ & ( (\key_debounce|output_deb~6_combout\ & (\key_debounce|output_deb~9_combout\ & (\key_debounce|output_deb~7_combout\ & 
-- \key_debounce|output_deb~8_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~6_combout\,
	datab => \key_debounce|ALT_INV_output_deb~9_combout\,
	datac => \key_debounce|ALT_INV_output_deb~7_combout\,
	datad => \key_debounce|ALT_INV_output_deb~8_combout\,
	datae => \key_debounce|ALT_INV_output_deb~11_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~10_combout\,
	combout => \key_debounce|output_deb~12_combout\);

-- Location: MLABCELL_X84_Y14_N36
\key_debounce|output_deb~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~13_combout\ = ( \key_debounce|shift\(165) & ( \key_debounce|shift\(169) & ( (\key_debounce|shift\(161) & (\key_debounce|shift\(177) & (\key_debounce|shift\(181) & \key_debounce|shift\(173)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(161),
	datab => \key_debounce|ALT_INV_shift\(177),
	datac => \key_debounce|ALT_INV_shift\(181),
	datad => \key_debounce|ALT_INV_shift\(173),
	datae => \key_debounce|ALT_INV_shift\(165),
	dataf => \key_debounce|ALT_INV_shift\(169),
	combout => \key_debounce|output_deb~13_combout\);

-- Location: MLABCELL_X87_Y14_N36
\key_debounce|output_deb~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~14_combout\ = ( \key_debounce|shift\(205) & ( \key_debounce|shift\(193) & ( (\key_debounce|shift\(197) & (\key_debounce|shift\(201) & (\key_debounce|shift\(185) & \key_debounce|shift\(189)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(197),
	datab => \key_debounce|ALT_INV_shift\(201),
	datac => \key_debounce|ALT_INV_shift\(185),
	datad => \key_debounce|ALT_INV_shift\(189),
	datae => \key_debounce|ALT_INV_shift\(205),
	dataf => \key_debounce|ALT_INV_shift\(193),
	combout => \key_debounce|output_deb~14_combout\);

-- Location: LABCELL_X80_Y14_N36
\key_debounce|output_deb~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~20_combout\ = ( \key_debounce|output_deb~13_combout\ & ( \key_debounce|output_deb~14_combout\ & ( (\key_debounce|output_deb~19_combout\ & (\key_debounce|output_deb~5_combout\ & (\key_debounce|output_deb~15_combout\ & 
-- \key_debounce|output_deb~12_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~19_combout\,
	datab => \key_debounce|ALT_INV_output_deb~5_combout\,
	datac => \key_debounce|ALT_INV_output_deb~15_combout\,
	datad => \key_debounce|ALT_INV_output_deb~12_combout\,
	datae => \key_debounce|ALT_INV_output_deb~13_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~14_combout\,
	combout => \key_debounce|output_deb~20_combout\);

-- Location: LABCELL_X80_Y11_N54
\key_debounce|is_LOW~63\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~63_combout\ = ( !\key_debounce|shift\(120) & ( !\key_debounce|shift\(112) & ( (!\key_debounce|shift\(114) & (!\key_debounce|shift\(116) & (!\key_debounce|shift\(118) & !\key_debounce|shift\(110)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(114),
	datab => \key_debounce|ALT_INV_shift\(116),
	datac => \key_debounce|ALT_INV_shift\(118),
	datad => \key_debounce|ALT_INV_shift\(110),
	datae => \key_debounce|ALT_INV_shift\(120),
	dataf => \key_debounce|ALT_INV_shift\(112),
	combout => \key_debounce|is_LOW~63_combout\);

-- Location: LABCELL_X80_Y13_N24
\key_debounce|is_LOW~64\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~64_combout\ = ( !\key_debounce|shift\(128) & ( !\key_debounce|shift\(122) & ( (!\key_debounce|shift\(126) & (!\key_debounce|shift\(132) & (!\key_debounce|shift\(130) & !\key_debounce|shift\(124)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(126),
	datab => \key_debounce|ALT_INV_shift\(132),
	datac => \key_debounce|ALT_INV_shift\(130),
	datad => \key_debounce|ALT_INV_shift\(124),
	datae => \key_debounce|ALT_INV_shift\(128),
	dataf => \key_debounce|ALT_INV_shift\(122),
	combout => \key_debounce|is_LOW~64_combout\);

-- Location: LABCELL_X79_Y10_N21
\key_debounce|is_LOW~62\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~62_combout\ = ( !\key_debounce|shift\(104) & ( (!\key_debounce|shift\(106) & (!\key_debounce|shift\(108) & !\key_debounce|shift\(102))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(106),
	datab => \key_debounce|ALT_INV_shift\(108),
	datac => \key_debounce|ALT_INV_shift\(102),
	dataf => \key_debounce|ALT_INV_shift\(104),
	combout => \key_debounce|is_LOW~62_combout\);

-- Location: LABCELL_X81_Y13_N54
\key_debounce|is_LOW~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~65_combout\ = ( !\key_debounce|shift\(154) & ( !\key_debounce|shift\(152) & ( (!\key_debounce|shift\(146) & (!\key_debounce|shift\(156) & (!\key_debounce|shift\(148) & !\key_debounce|shift\(150)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(146),
	datab => \key_debounce|ALT_INV_shift\(156),
	datac => \key_debounce|ALT_INV_shift\(148),
	datad => \key_debounce|ALT_INV_shift\(150),
	datae => \key_debounce|ALT_INV_shift\(154),
	dataf => \key_debounce|ALT_INV_shift\(152),
	combout => \key_debounce|is_LOW~65_combout\);

-- Location: LABCELL_X79_Y13_N15
\key_debounce|is_LOW~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~66_combout\ = ( !\key_debounce|shift\(136) & ( (!\key_debounce|shift\(144) & (!\key_debounce|shift\(142) & (!\key_debounce|shift\(138) & !\key_debounce|shift\(140)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(144),
	datab => \key_debounce|ALT_INV_shift\(142),
	datac => \key_debounce|ALT_INV_shift\(138),
	datad => \key_debounce|ALT_INV_shift\(140),
	dataf => \key_debounce|ALT_INV_shift\(136),
	combout => \key_debounce|is_LOW~66_combout\);

-- Location: LABCELL_X79_Y13_N24
\key_debounce|is_LOW~67\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~67_combout\ = ( \key_debounce|is_LOW~66_combout\ & ( !\key_debounce|shift\(134) & ( (\key_debounce|is_LOW~63_combout\ & (\key_debounce|is_LOW~64_combout\ & (\key_debounce|is_LOW~62_combout\ & \key_debounce|is_LOW~65_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~63_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~64_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~62_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~65_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~66_combout\,
	dataf => \key_debounce|ALT_INV_shift\(134),
	combout => \key_debounce|is_LOW~67_combout\);

-- Location: LABCELL_X83_Y17_N48
\key_debounce|is_LOW~71\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~71_combout\ = ( !\key_debounce|shift\(426) & ( !\key_debounce|shift\(430) & ( (!\key_debounce|shift\(424) & (!\key_debounce|shift\(420) & (!\key_debounce|shift\(422) & !\key_debounce|shift\(428)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(424),
	datab => \key_debounce|ALT_INV_shift\(420),
	datac => \key_debounce|ALT_INV_shift\(422),
	datad => \key_debounce|ALT_INV_shift\(428),
	datae => \key_debounce|ALT_INV_shift\(426),
	dataf => \key_debounce|ALT_INV_shift\(430),
	combout => \key_debounce|is_LOW~71_combout\);

-- Location: MLABCELL_X82_Y17_N24
\key_debounce|is_LOW~70\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~70_combout\ = ( !\key_debounce|shift\(416) & ( !\key_debounce|shift\(408) & ( (!\key_debounce|shift\(410) & (!\key_debounce|shift\(412) & (!\key_debounce|shift\(418) & !\key_debounce|shift\(414)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(410),
	datab => \key_debounce|ALT_INV_shift\(412),
	datac => \key_debounce|ALT_INV_shift\(418),
	datad => \key_debounce|ALT_INV_shift\(414),
	datae => \key_debounce|ALT_INV_shift\(416),
	dataf => \key_debounce|ALT_INV_shift\(408),
	combout => \key_debounce|is_LOW~70_combout\);

-- Location: LABCELL_X80_Y17_N54
\key_debounce|is_LOW~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~69_combout\ = ( !\key_debounce|shift\(352) & ( !\key_debounce|shift\(406) & ( (!\key_debounce|shift\(354) & (!\key_debounce|shift\(350) & (!\key_debounce|shift\(348) & !\key_debounce|shift\(346)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(354),
	datab => \key_debounce|ALT_INV_shift\(350),
	datac => \key_debounce|ALT_INV_shift\(348),
	datad => \key_debounce|ALT_INV_shift\(346),
	datae => \key_debounce|ALT_INV_shift\(352),
	dataf => \key_debounce|ALT_INV_shift\(406),
	combout => \key_debounce|is_LOW~69_combout\);

-- Location: MLABCELL_X84_Y17_N24
\key_debounce|is_LOW~72\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~72_combout\ = ( !\key_debounce|shift\(6) & ( !\key_debounce|shift\(486) & ( (!\key_debounce|shift\(496) & (!\key_debounce|shift\(482) & (!\key_debounce|shift\(484) & !\key_debounce|shift\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(496),
	datab => \key_debounce|ALT_INV_shift\(482),
	datac => \key_debounce|ALT_INV_shift\(484),
	datad => \key_debounce|ALT_INV_shift\(4),
	datae => \key_debounce|ALT_INV_shift\(6),
	dataf => \key_debounce|ALT_INV_shift\(486),
	combout => \key_debounce|is_LOW~72_combout\);

-- Location: LABCELL_X85_Y18_N24
\key_debounce|is_LOW~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~73_combout\ = ( !\key_debounce|shift\(462) & ( (!\key_debounce|shift\(460) & (!\key_debounce|shift\(466) & (!\key_debounce|shift\(468) & !\key_debounce|shift\(464)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(460),
	datab => \key_debounce|ALT_INV_shift\(466),
	datac => \key_debounce|ALT_INV_shift\(468),
	datad => \key_debounce|ALT_INV_shift\(464),
	dataf => \key_debounce|ALT_INV_shift\(462),
	combout => \key_debounce|is_LOW~73_combout\);

-- Location: LABCELL_X83_Y17_N24
\key_debounce|is_LOW~74\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~74_combout\ = ( \key_debounce|is_LOW~73_combout\ & ( !\key_debounce|shift\(458) & ( (\key_debounce|is_LOW~71_combout\ & (\key_debounce|is_LOW~70_combout\ & (\key_debounce|is_LOW~69_combout\ & \key_debounce|is_LOW~72_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~71_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~70_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~69_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~72_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~73_combout\,
	dataf => \key_debounce|ALT_INV_shift\(458),
	combout => \key_debounce|is_LOW~74_combout\);

-- Location: LABCELL_X83_Y14_N42
\key_debounce|is_LOW~75\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~75_combout\ = ( !\key_debounce|shift\(158) & ( !\key_debounce|shift\(162) & ( (!\key_debounce|shift\(166) & (!\key_debounce|shift\(164) & (!\key_debounce|shift\(160) & !\key_debounce|shift\(168)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(166),
	datab => \key_debounce|ALT_INV_shift\(164),
	datac => \key_debounce|ALT_INV_shift\(160),
	datad => \key_debounce|ALT_INV_shift\(168),
	datae => \key_debounce|ALT_INV_shift\(158),
	dataf => \key_debounce|ALT_INV_shift\(162),
	combout => \key_debounce|is_LOW~75_combout\);

-- Location: LABCELL_X83_Y16_N18
\key_debounce|is_LOW~80\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~80_combout\ = ( !\key_debounce|shift\(312) & ( (!\key_debounce|shift\(316) & (!\key_debounce|shift\(314) & (!\key_debounce|shift\(320) & !\key_debounce|shift\(318)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(316),
	datab => \key_debounce|ALT_INV_shift\(314),
	datac => \key_debounce|ALT_INV_shift\(320),
	datad => \key_debounce|ALT_INV_shift\(318),
	dataf => \key_debounce|ALT_INV_shift\(312),
	combout => \key_debounce|is_LOW~80_combout\);

-- Location: MLABCELL_X84_Y13_N48
\key_debounce|is_LOW~78\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~78_combout\ = ( !\key_debounce|shift\(306) & ( (!\key_debounce|shift\(308) & (!\key_debounce|shift\(198) & (!\key_debounce|shift\(200) & !\key_debounce|shift\(196)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(308),
	datab => \key_debounce|ALT_INV_shift\(198),
	datac => \key_debounce|ALT_INV_shift\(200),
	datad => \key_debounce|ALT_INV_shift\(196),
	dataf => \key_debounce|ALT_INV_shift\(306),
	combout => \key_debounce|is_LOW~78_combout\);

-- Location: LABCELL_X81_Y16_N18
\key_debounce|is_LOW~79\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~79_combout\ = ( !\key_debounce|shift\(326) & ( (!\key_debounce|shift\(324) & (!\key_debounce|shift\(330) & (!\key_debounce|shift\(332) & !\key_debounce|shift\(328)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(324),
	datab => \key_debounce|ALT_INV_shift\(330),
	datac => \key_debounce|ALT_INV_shift\(332),
	datad => \key_debounce|ALT_INV_shift\(328),
	dataf => \key_debounce|ALT_INV_shift\(326),
	combout => \key_debounce|is_LOW~79_combout\);

-- Location: LABCELL_X83_Y14_N18
\key_debounce|is_LOW~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~81_combout\ = ( !\key_debounce|shift\(310) & ( !\key_debounce|shift\(194) & ( (\key_debounce|is_LOW~80_combout\ & (\key_debounce|is_LOW~78_combout\ & (\key_debounce|is_LOW~79_combout\ & !\key_debounce|shift\(322)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~80_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~78_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~79_combout\,
	datad => \key_debounce|ALT_INV_shift\(322),
	datae => \key_debounce|ALT_INV_shift\(310),
	dataf => \key_debounce|ALT_INV_shift\(194),
	combout => \key_debounce|is_LOW~81_combout\);

-- Location: MLABCELL_X84_Y14_N54
\key_debounce|is_LOW~76\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~76_combout\ = ( !\key_debounce|shift\(174) & ( !\key_debounce|shift\(178) & ( (!\key_debounce|shift\(170) & (!\key_debounce|shift\(176) & (!\key_debounce|shift\(172) & !\key_debounce|shift\(180)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(170),
	datab => \key_debounce|ALT_INV_shift\(176),
	datac => \key_debounce|ALT_INV_shift\(172),
	datad => \key_debounce|ALT_INV_shift\(180),
	datae => \key_debounce|ALT_INV_shift\(174),
	dataf => \key_debounce|ALT_INV_shift\(178),
	combout => \key_debounce|is_LOW~76_combout\);

-- Location: LABCELL_X81_Y17_N54
\key_debounce|is_LOW~68\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~68_combout\ = ( !\key_debounce|shift\(340) & ( !\key_debounce|shift\(334) & ( (!\key_debounce|shift\(344) & (!\key_debounce|shift\(338) & (!\key_debounce|shift\(336) & !\key_debounce|shift\(342)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(344),
	datab => \key_debounce|ALT_INV_shift\(338),
	datac => \key_debounce|ALT_INV_shift\(336),
	datad => \key_debounce|ALT_INV_shift\(342),
	datae => \key_debounce|ALT_INV_shift\(340),
	dataf => \key_debounce|ALT_INV_shift\(334),
	combout => \key_debounce|is_LOW~68_combout\);

-- Location: MLABCELL_X87_Y14_N24
\key_debounce|is_LOW~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~77_combout\ = ( !\key_debounce|shift\(186) & ( !\key_debounce|shift\(190) & ( (!\key_debounce|shift\(184) & (!\key_debounce|shift\(182) & (!\key_debounce|shift\(188) & !\key_debounce|shift\(192)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(184),
	datab => \key_debounce|ALT_INV_shift\(182),
	datac => \key_debounce|ALT_INV_shift\(188),
	datad => \key_debounce|ALT_INV_shift\(192),
	datae => \key_debounce|ALT_INV_shift\(186),
	dataf => \key_debounce|ALT_INV_shift\(190),
	combout => \key_debounce|is_LOW~77_combout\);

-- Location: LABCELL_X83_Y14_N24
\key_debounce|is_LOW~82\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~82_combout\ = ( \key_debounce|is_LOW~68_combout\ & ( \key_debounce|is_LOW~77_combout\ & ( (\key_debounce|is_LOW~74_combout\ & (\key_debounce|is_LOW~75_combout\ & (\key_debounce|is_LOW~81_combout\ & \key_debounce|is_LOW~76_combout\))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~74_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~75_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~81_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~76_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~68_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~77_combout\,
	combout => \key_debounce|is_LOW~82_combout\);

-- Location: MLABCELL_X82_Y12_N39
\key_debounce|is_LOW~83\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~83_combout\ = ( !\key_debounce|shift\(13) & ( (!\key_debounce|shift\(17) & !\key_debounce|shift\(9)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(17),
	datab => \key_debounce|ALT_INV_shift\(9),
	dataf => \key_debounce|ALT_INV_shift\(13),
	combout => \key_debounce|is_LOW~83_combout\);

-- Location: LABCELL_X83_Y11_N18
\key_debounce|is_LOW~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~85_combout\ = ( !\key_debounce|shift\(57) & ( !\key_debounce|shift\(65) & ( (!\key_debounce|shift\(53) & (!\key_debounce|shift\(49) & (!\key_debounce|shift\(45) & !\key_debounce|shift\(61)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(53),
	datab => \key_debounce|ALT_INV_shift\(49),
	datac => \key_debounce|ALT_INV_shift\(45),
	datad => \key_debounce|ALT_INV_shift\(61),
	datae => \key_debounce|ALT_INV_shift\(57),
	dataf => \key_debounce|ALT_INV_shift\(65),
	combout => \key_debounce|is_LOW~85_combout\);

-- Location: LABCELL_X83_Y11_N9
\key_debounce|is_LOW~86\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~86_combout\ = ( !\key_debounce|shift\(206) & ( (!\key_debounce|shift\(208) & (!\key_debounce|shift\(204) & (!\key_debounce|shift\(210) & !\key_debounce|shift\(202)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(208),
	datab => \key_debounce|ALT_INV_shift\(204),
	datac => \key_debounce|ALT_INV_shift\(210),
	datad => \key_debounce|ALT_INV_shift\(202),
	dataf => \key_debounce|ALT_INV_shift\(206),
	combout => \key_debounce|is_LOW~86_combout\);

-- Location: LABCELL_X83_Y11_N48
\key_debounce|is_LOW~87\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~87_combout\ = ( !\key_debounce|shift\(77) & ( (!\key_debounce|shift\(73) & (!\key_debounce|shift\(89) & (!\key_debounce|shift\(85) & !\key_debounce|shift\(81)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(73),
	datab => \key_debounce|ALT_INV_shift\(89),
	datac => \key_debounce|ALT_INV_shift\(85),
	datad => \key_debounce|ALT_INV_shift\(81),
	dataf => \key_debounce|ALT_INV_shift\(77),
	combout => \key_debounce|is_LOW~87_combout\);

-- Location: LABCELL_X80_Y10_N54
\key_debounce|is_LOW~84\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~84_combout\ = ( !\key_debounce|shift\(33) & ( !\key_debounce|shift\(41) & ( (!\key_debounce|shift\(29) & (!\key_debounce|shift\(25) & (!\key_debounce|shift\(21) & !\key_debounce|shift\(37)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(29),
	datab => \key_debounce|ALT_INV_shift\(25),
	datac => \key_debounce|ALT_INV_shift\(21),
	datad => \key_debounce|ALT_INV_shift\(37),
	datae => \key_debounce|ALT_INV_shift\(33),
	dataf => \key_debounce|ALT_INV_shift\(41),
	combout => \key_debounce|is_LOW~84_combout\);

-- Location: LABCELL_X83_Y11_N54
\key_debounce|is_LOW~88\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~88_combout\ = ( \key_debounce|is_LOW~87_combout\ & ( \key_debounce|is_LOW~84_combout\ & ( (\key_debounce|is_LOW~85_combout\ & (\key_debounce|is_LOW~86_combout\ & (!\key_debounce|shift\(69) & !\key_debounce|shift\(93)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~85_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~86_combout\,
	datac => \key_debounce|ALT_INV_shift\(69),
	datad => \key_debounce|ALT_INV_shift\(93),
	datae => \key_debounce|ALT_INV_is_LOW~87_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~84_combout\,
	combout => \key_debounce|is_LOW~88_combout\);

-- Location: LABCELL_X83_Y13_N24
\key_debounce|is_LOW~96\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~96_combout\ = ( !\key_debounce|shift\(218) & ( !\key_debounce|shift\(214) & ( (!\key_debounce|shift\(216) & (!\key_debounce|shift\(220) & (!\key_debounce|shift\(212) & !\key_debounce|shift\(222)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(216),
	datab => \key_debounce|ALT_INV_shift\(220),
	datac => \key_debounce|ALT_INV_shift\(212),
	datad => \key_debounce|ALT_INV_shift\(222),
	datae => \key_debounce|ALT_INV_shift\(218),
	dataf => \key_debounce|ALT_INV_shift\(214),
	combout => \key_debounce|is_LOW~96_combout\);

-- Location: MLABCELL_X82_Y15_N24
\key_debounce|is_LOW~98\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~98_combout\ = ( !\key_debounce|shift\(244) & ( !\key_debounce|shift\(242) & ( (!\key_debounce|shift\(246) & (!\key_debounce|shift\(236) & (!\key_debounce|shift\(240) & !\key_debounce|shift\(238)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(246),
	datab => \key_debounce|ALT_INV_shift\(236),
	datac => \key_debounce|ALT_INV_shift\(240),
	datad => \key_debounce|ALT_INV_shift\(238),
	datae => \key_debounce|ALT_INV_shift\(244),
	dataf => \key_debounce|ALT_INV_shift\(242),
	combout => \key_debounce|is_LOW~98_combout\);

-- Location: LABCELL_X79_Y14_N51
\key_debounce|is_LOW~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~101_combout\ = ( !\key_debounce|shift\(269) & ( (!\key_debounce|shift\(265) & (!\key_debounce|shift\(273) & (!\key_debounce|shift\(281) & !\key_debounce|shift\(277)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(265),
	datab => \key_debounce|ALT_INV_shift\(273),
	datac => \key_debounce|ALT_INV_shift\(281),
	datad => \key_debounce|ALT_INV_shift\(277),
	dataf => \key_debounce|ALT_INV_shift\(269),
	combout => \key_debounce|is_LOW~101_combout\);

-- Location: LABCELL_X81_Y14_N15
\key_debounce|is_LOW~100\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~100_combout\ = ( !\key_debounce|shift\(358) & ( (!\key_debounce|shift\(356) & (!\key_debounce|shift\(289) & (!\key_debounce|shift\(297) & !\key_debounce|shift\(293)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(356),
	datab => \key_debounce|ALT_INV_shift\(289),
	datac => \key_debounce|ALT_INV_shift\(297),
	datad => \key_debounce|ALT_INV_shift\(293),
	dataf => \key_debounce|ALT_INV_shift\(358),
	combout => \key_debounce|is_LOW~100_combout\);

-- Location: LABCELL_X81_Y14_N9
\key_debounce|is_LOW~99\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~99_combout\ = ( !\key_debounce|shift\(257) & ( (!\key_debounce|shift\(253) & (!\key_debounce|shift\(255) & (!\key_debounce|shift\(254) & !\key_debounce|shift\(250)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(253),
	datab => \key_debounce|ALT_INV_shift\(255),
	datac => \key_debounce|ALT_INV_shift\(254),
	datad => \key_debounce|ALT_INV_shift\(250),
	dataf => \key_debounce|ALT_INV_shift\(257),
	combout => \key_debounce|is_LOW~99_combout\);

-- Location: LABCELL_X81_Y14_N54
\key_debounce|is_LOW~102\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~102_combout\ = ( !\key_debounce|shift\(261) & ( !\key_debounce|shift\(285) & ( (\key_debounce|is_LOW~101_combout\ & (\key_debounce|is_LOW~100_combout\ & (!\key_debounce|shift\(248) & \key_debounce|is_LOW~99_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~101_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~100_combout\,
	datac => \key_debounce|ALT_INV_shift\(248),
	datad => \key_debounce|ALT_INV_is_LOW~99_combout\,
	datae => \key_debounce|ALT_INV_shift\(261),
	dataf => \key_debounce|ALT_INV_shift\(285),
	combout => \key_debounce|is_LOW~102_combout\);

-- Location: LABCELL_X85_Y17_N18
\key_debounce|is_LOW~94\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~94_combout\ = ( !\key_debounce|shift\(474) & ( (!\key_debounce|shift\(449) & (!\key_debounce|shift\(472) & (!\key_debounce|shift\(470) & !\key_debounce|shift\(453)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(449),
	datab => \key_debounce|ALT_INV_shift\(472),
	datac => \key_debounce|ALT_INV_shift\(470),
	datad => \key_debounce|ALT_INV_shift\(453),
	dataf => \key_debounce|ALT_INV_shift\(474),
	combout => \key_debounce|is_LOW~94_combout\);

-- Location: LABCELL_X80_Y15_N24
\key_debounce|is_LOW~91\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~91_combout\ = ( !\key_debounce|shift\(393) & ( !\key_debounce|shift\(385) & ( (!\key_debounce|shift\(389) & (!\key_debounce|shift\(401) & (!\key_debounce|shift\(432) & !\key_debounce|shift\(397)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(389),
	datab => \key_debounce|ALT_INV_shift\(401),
	datac => \key_debounce|ALT_INV_shift\(432),
	datad => \key_debounce|ALT_INV_shift\(397),
	datae => \key_debounce|ALT_INV_shift\(393),
	dataf => \key_debounce|ALT_INV_shift\(385),
	combout => \key_debounce|is_LOW~91_combout\);

-- Location: MLABCELL_X84_Y15_N18
\key_debounce|is_LOW~90\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~90_combout\ = ( !\key_debounce|shift\(378) & ( !\key_debounce|shift\(376) & ( (!\key_debounce|shift\(381) & (!\key_debounce|shift\(374) & (!\key_debounce|shift\(372) & !\key_debounce|shift\(380)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(381),
	datab => \key_debounce|ALT_INV_shift\(374),
	datac => \key_debounce|ALT_INV_shift\(372),
	datad => \key_debounce|ALT_INV_shift\(380),
	datae => \key_debounce|ALT_INV_shift\(378),
	dataf => \key_debounce|ALT_INV_shift\(376),
	combout => \key_debounce|is_LOW~90_combout\);

-- Location: MLABCELL_X84_Y15_N54
\key_debounce|is_LOW~92\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~92_combout\ = ( !\key_debounce|shift\(436) & ( !\key_debounce|shift\(438) & ( (!\key_debounce|shift\(379) & (!\key_debounce|shift\(434) & (!\key_debounce|shift\(444) & !\key_debounce|shift\(440)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(379),
	datab => \key_debounce|ALT_INV_shift\(434),
	datac => \key_debounce|ALT_INV_shift\(444),
	datad => \key_debounce|ALT_INV_shift\(440),
	datae => \key_debounce|ALT_INV_shift\(436),
	dataf => \key_debounce|ALT_INV_shift\(438),
	combout => \key_debounce|is_LOW~92_combout\);

-- Location: MLABCELL_X87_Y15_N54
\key_debounce|is_LOW~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~93_combout\ = ( !\key_debounce|shift\(481) & ( !\key_debounce|shift\(493) & ( (!\key_debounce|shift\(498) & (!\key_debounce|shift\(490) & (!\key_debounce|shift\(477) & !\key_debounce|shift\(488)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(498),
	datab => \key_debounce|ALT_INV_shift\(490),
	datac => \key_debounce|ALT_INV_shift\(477),
	datad => \key_debounce|ALT_INV_shift\(488),
	datae => \key_debounce|ALT_INV_shift\(481),
	dataf => \key_debounce|ALT_INV_shift\(493),
	combout => \key_debounce|is_LOW~93_combout\);

-- Location: LABCELL_X83_Y15_N42
\key_debounce|is_LOW~95\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~95_combout\ = ( \key_debounce|is_LOW~92_combout\ & ( \key_debounce|is_LOW~93_combout\ & ( (\key_debounce|is_LOW~94_combout\ & (\key_debounce|is_LOW~91_combout\ & (!\key_debounce|shift\(445) & \key_debounce|is_LOW~90_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~94_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~91_combout\,
	datac => \key_debounce|ALT_INV_shift\(445),
	datad => \key_debounce|ALT_INV_is_LOW~90_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~92_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~93_combout\,
	combout => \key_debounce|is_LOW~95_combout\);

-- Location: MLABCELL_X78_Y15_N54
\key_debounce|is_LOW~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~89_combout\ = ( !\key_debounce|shift\(360) & ( !\key_debounce|shift\(370) & ( (!\key_debounce|shift\(364) & (!\key_debounce|shift\(366) & (!\key_debounce|shift\(368) & !\key_debounce|shift\(362)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(364),
	datab => \key_debounce|ALT_INV_shift\(366),
	datac => \key_debounce|ALT_INV_shift\(368),
	datad => \key_debounce|ALT_INV_shift\(362),
	datae => \key_debounce|ALT_INV_shift\(360),
	dataf => \key_debounce|ALT_INV_shift\(370),
	combout => \key_debounce|is_LOW~89_combout\);

-- Location: LABCELL_X83_Y15_N18
\key_debounce|is_LOW~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~97_combout\ = ( !\key_debounce|shift\(224) & ( !\key_debounce|shift\(232) & ( (!\key_debounce|shift\(228) & (!\key_debounce|shift\(234) & (!\key_debounce|shift\(226) & !\key_debounce|shift\(230)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(228),
	datab => \key_debounce|ALT_INV_shift\(234),
	datac => \key_debounce|ALT_INV_shift\(226),
	datad => \key_debounce|ALT_INV_shift\(230),
	datae => \key_debounce|ALT_INV_shift\(224),
	dataf => \key_debounce|ALT_INV_shift\(232),
	combout => \key_debounce|is_LOW~97_combout\);

-- Location: LABCELL_X83_Y15_N54
\key_debounce|is_LOW~103\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~103_combout\ = ( \key_debounce|is_LOW~89_combout\ & ( \key_debounce|is_LOW~97_combout\ & ( (\key_debounce|is_LOW~96_combout\ & (\key_debounce|is_LOW~98_combout\ & (\key_debounce|is_LOW~102_combout\ & 
-- \key_debounce|is_LOW~95_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~96_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~98_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~102_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~95_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~89_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~97_combout\,
	combout => \key_debounce|is_LOW~103_combout\);

-- Location: MLABCELL_X82_Y12_N3
\key_debounce|is_LOW~104\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~104_combout\ = ( !\key_debounce|shift\(0) & ( \key_debounce|is_LOW~103_combout\ & ( (\key_debounce|is_LOW~67_combout\ & (\key_debounce|is_LOW~82_combout\ & (\key_debounce|is_LOW~83_combout\ & \key_debounce|is_LOW~88_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~67_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~82_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~83_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~88_combout\,
	datae => \key_debounce|ALT_INV_shift\(0),
	dataf => \key_debounce|ALT_INV_is_LOW~103_combout\,
	combout => \key_debounce|is_LOW~104_combout\);

-- Location: MLABCELL_X78_Y14_N12
\key_debounce|is_LOW~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~18_combout\ = ( !\key_debounce|shift\(271) & ( (!\key_debounce|shift\(279) & (!\key_debounce|shift\(287) & (!\key_debounce|shift\(301) & !\key_debounce|shift\(305)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(279),
	datab => \key_debounce|ALT_INV_shift\(287),
	datac => \key_debounce|ALT_INV_shift\(301),
	datad => \key_debounce|ALT_INV_shift\(305),
	dataf => \key_debounce|ALT_INV_shift\(271),
	combout => \key_debounce|is_LOW~18_combout\);

-- Location: LABCELL_X81_Y16_N12
\key_debounce|is_LOW~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~17_combout\ = ( !\key_debounce|shift\(325) & ( (!\key_debounce|shift\(321) & (!\key_debounce|shift\(329) & (!\key_debounce|shift\(313) & !\key_debounce|shift\(317)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(321),
	datab => \key_debounce|ALT_INV_shift\(329),
	datac => \key_debounce|ALT_INV_shift\(313),
	datad => \key_debounce|ALT_INV_shift\(317),
	dataf => \key_debounce|ALT_INV_shift\(325),
	combout => \key_debounce|is_LOW~17_combout\);

-- Location: LABCELL_X80_Y14_N6
\key_debounce|is_LOW~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~16_combout\ = ( !\key_debounce|shift\(259) & ( (!\key_debounce|shift\(249) & (!\key_debounce|shift\(241) & (!\key_debounce|shift\(245) & !\key_debounce|shift\(237)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(249),
	datab => \key_debounce|ALT_INV_shift\(241),
	datac => \key_debounce|ALT_INV_shift\(245),
	datad => \key_debounce|ALT_INV_shift\(237),
	dataf => \key_debounce|ALT_INV_shift\(259),
	combout => \key_debounce|is_LOW~16_combout\);

-- Location: LABCELL_X80_Y14_N48
\key_debounce|is_LOW~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~19_combout\ = ( \key_debounce|is_LOW~17_combout\ & ( \key_debounce|is_LOW~16_combout\ & ( (!\key_debounce|shift\(309) & (!\key_debounce|shift\(263) & (\key_debounce|is_LOW~18_combout\ & !\key_debounce|shift\(233)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(309),
	datab => \key_debounce|ALT_INV_shift\(263),
	datac => \key_debounce|ALT_INV_is_LOW~18_combout\,
	datad => \key_debounce|ALT_INV_shift\(233),
	datae => \key_debounce|ALT_INV_is_LOW~17_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~16_combout\,
	combout => \key_debounce|is_LOW~19_combout\);

-- Location: MLABCELL_X84_Y17_N18
\key_debounce|is_LOW~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~10_combout\ = ( !\key_debounce|shift\(3) & ( !\key_debounce|shift\(473) & ( (!\key_debounce|shift\(479) & (!\key_debounce|shift\(489) & (!\key_debounce|shift\(497) & !\key_debounce|shift\(485)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(479),
	datab => \key_debounce|ALT_INV_shift\(489),
	datac => \key_debounce|ALT_INV_shift\(497),
	datad => \key_debounce|ALT_INV_shift\(485),
	datae => \key_debounce|ALT_INV_shift\(3),
	dataf => \key_debounce|ALT_INV_shift\(473),
	combout => \key_debounce|is_LOW~10_combout\);

-- Location: MLABCELL_X78_Y15_N48
\key_debounce|is_LOW~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~7_combout\ = ( !\key_debounce|shift\(377) & ( !\key_debounce|shift\(361) & ( (!\key_debounce|shift\(357) & (!\key_debounce|shift\(369) & (!\key_debounce|shift\(373) & !\key_debounce|shift\(365)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(357),
	datab => \key_debounce|ALT_INV_shift\(369),
	datac => \key_debounce|ALT_INV_shift\(373),
	datad => \key_debounce|ALT_INV_shift\(365),
	datae => \key_debounce|ALT_INV_shift\(377),
	dataf => \key_debounce|ALT_INV_shift\(361),
	combout => \key_debounce|is_LOW~7_combout\);

-- Location: LABCELL_X81_Y17_N48
\key_debounce|is_LOW~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~6_combout\ = ( !\key_debounce|shift\(353) & ( !\key_debounce|shift\(345) & ( (!\key_debounce|shift\(333) & (!\key_debounce|shift\(337) & (!\key_debounce|shift\(349) & !\key_debounce|shift\(341)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(333),
	datab => \key_debounce|ALT_INV_shift\(337),
	datac => \key_debounce|ALT_INV_shift\(349),
	datad => \key_debounce|ALT_INV_shift\(341),
	datae => \key_debounce|ALT_INV_shift\(353),
	dataf => \key_debounce|ALT_INV_shift\(345),
	combout => \key_debounce|is_LOW~6_combout\);

-- Location: LABCELL_X85_Y18_N54
\key_debounce|is_LOW~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~11_combout\ = ( !\key_debounce|shift\(447) & ( !\key_debounce|shift\(465) & ( (!\key_debounce|shift\(469) & (!\key_debounce|shift\(461) & (!\key_debounce|shift\(441) & !\key_debounce|shift\(457)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(469),
	datab => \key_debounce|ALT_INV_shift\(461),
	datac => \key_debounce|ALT_INV_shift\(441),
	datad => \key_debounce|ALT_INV_shift\(457),
	datae => \key_debounce|ALT_INV_shift\(447),
	dataf => \key_debounce|ALT_INV_shift\(465),
	combout => \key_debounce|is_LOW~11_combout\);

-- Location: LABCELL_X83_Y17_N12
\key_debounce|is_LOW~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~9_combout\ = ( !\key_debounce|shift\(437) & ( !\key_debounce|shift\(425) & ( (!\key_debounce|shift\(433) & (!\key_debounce|shift\(429) & (!\key_debounce|shift\(421) & !\key_debounce|shift\(417)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(433),
	datab => \key_debounce|ALT_INV_shift\(429),
	datac => \key_debounce|ALT_INV_shift\(421),
	datad => \key_debounce|ALT_INV_shift\(417),
	datae => \key_debounce|ALT_INV_shift\(437),
	dataf => \key_debounce|ALT_INV_shift\(425),
	combout => \key_debounce|is_LOW~9_combout\);

-- Location: LABCELL_X85_Y15_N18
\key_debounce|is_LOW~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~8_combout\ = ( !\key_debounce|shift\(413) & ( !\key_debounce|shift\(409) & ( (!\key_debounce|shift\(399) & (!\key_debounce|shift\(405) & (!\key_debounce|shift\(383) & !\key_debounce|shift\(391)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(399),
	datab => \key_debounce|ALT_INV_shift\(405),
	datac => \key_debounce|ALT_INV_shift\(383),
	datad => \key_debounce|ALT_INV_shift\(391),
	datae => \key_debounce|ALT_INV_shift\(413),
	dataf => \key_debounce|ALT_INV_shift\(409),
	combout => \key_debounce|is_LOW~8_combout\);

-- Location: LABCELL_X85_Y15_N54
\key_debounce|is_LOW~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~12_combout\ = ( \key_debounce|is_LOW~9_combout\ & ( \key_debounce|is_LOW~8_combout\ & ( (\key_debounce|is_LOW~10_combout\ & (\key_debounce|is_LOW~7_combout\ & (\key_debounce|is_LOW~6_combout\ & \key_debounce|is_LOW~11_combout\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~10_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~7_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~6_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~11_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~9_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~8_combout\,
	combout => \key_debounce|is_LOW~12_combout\);

-- Location: LABCELL_X83_Y13_N18
\key_debounce|is_LOW~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~15_combout\ = ( !\key_debounce|shift\(229) & ( !\key_debounce|shift\(209) & ( (!\key_debounce|shift\(225) & (!\key_debounce|shift\(213) & (!\key_debounce|shift\(217) & !\key_debounce|shift\(221)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(225),
	datab => \key_debounce|ALT_INV_shift\(213),
	datac => \key_debounce|ALT_INV_shift\(217),
	datad => \key_debounce|ALT_INV_shift\(221),
	datae => \key_debounce|ALT_INV_shift\(229),
	dataf => \key_debounce|ALT_INV_shift\(209),
	combout => \key_debounce|is_LOW~15_combout\);

-- Location: MLABCELL_X84_Y14_N48
\key_debounce|is_LOW~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~13_combout\ = ( !\key_debounce|shift\(165) & ( !\key_debounce|shift\(169) & ( (!\key_debounce|shift\(161) & (!\key_debounce|shift\(177) & (!\key_debounce|shift\(181) & !\key_debounce|shift\(173)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(161),
	datab => \key_debounce|ALT_INV_shift\(177),
	datac => \key_debounce|ALT_INV_shift\(181),
	datad => \key_debounce|ALT_INV_shift\(173),
	datae => \key_debounce|ALT_INV_shift\(165),
	dataf => \key_debounce|ALT_INV_shift\(169),
	combout => \key_debounce|is_LOW~13_combout\);

-- Location: LABCELL_X81_Y12_N21
\key_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~0_combout\ = ( !\key_debounce|shift\(7) & ( (!\key_debounce|shift\(11) & (!\key_debounce|shift\(19) & !\key_debounce|shift\(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(11),
	datab => \key_debounce|ALT_INV_shift\(19),
	datac => \key_debounce|ALT_INV_shift\(15),
	dataf => \key_debounce|ALT_INV_shift\(7),
	combout => \key_debounce|is_LOW~0_combout\);

-- Location: LABCELL_X79_Y10_N54
\key_debounce|is_LOW~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~2_combout\ = ( !\key_debounce|shift\(71) & ( !\key_debounce|shift\(79) & ( (!\key_debounce|shift\(97) & (!\key_debounce|shift\(105) & (!\key_debounce|shift\(101) & !\key_debounce|shift\(109)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(97),
	datab => \key_debounce|ALT_INV_shift\(105),
	datac => \key_debounce|ALT_INV_shift\(101),
	datad => \key_debounce|ALT_INV_shift\(109),
	datae => \key_debounce|ALT_INV_shift\(71),
	dataf => \key_debounce|ALT_INV_shift\(79),
	combout => \key_debounce|is_LOW~2_combout\);

-- Location: LABCELL_X81_Y12_N12
\key_debounce|is_LOW~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~1_combout\ = ( !\key_debounce|shift\(55) & ( !\key_debounce|shift\(47) & ( (!\key_debounce|shift\(39) & (!\key_debounce|shift\(23) & (!\key_debounce|shift\(63) & !\key_debounce|shift\(31)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(39),
	datab => \key_debounce|ALT_INV_shift\(23),
	datac => \key_debounce|ALT_INV_shift\(63),
	datad => \key_debounce|ALT_INV_shift\(31),
	datae => \key_debounce|ALT_INV_shift\(55),
	dataf => \key_debounce|ALT_INV_shift\(47),
	combout => \key_debounce|is_LOW~1_combout\);

-- Location: LABCELL_X81_Y12_N3
\key_debounce|is_LOW~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~4_combout\ = ( !\key_debounce|shift\(121) & ( (!\key_debounce|shift\(117) & (!\key_debounce|shift\(125) & (!\key_debounce|shift\(133) & !\key_debounce|shift\(129)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(117),
	datab => \key_debounce|ALT_INV_shift\(125),
	datac => \key_debounce|ALT_INV_shift\(133),
	datad => \key_debounce|ALT_INV_shift\(129),
	dataf => \key_debounce|ALT_INV_shift\(121),
	combout => \key_debounce|is_LOW~4_combout\);

-- Location: MLABCELL_X82_Y13_N42
\key_debounce|is_LOW~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~3_combout\ = ( !\key_debounce|shift\(137) & ( !\key_debounce|shift\(157) & ( (!\key_debounce|shift\(141) & (!\key_debounce|shift\(149) & (!\key_debounce|shift\(145) & !\key_debounce|shift\(153)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(141),
	datab => \key_debounce|ALT_INV_shift\(149),
	datac => \key_debounce|ALT_INV_shift\(145),
	datad => \key_debounce|ALT_INV_shift\(153),
	datae => \key_debounce|ALT_INV_shift\(137),
	dataf => \key_debounce|ALT_INV_shift\(157),
	combout => \key_debounce|is_LOW~3_combout\);

-- Location: LABCELL_X81_Y12_N48
\key_debounce|is_LOW~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~5_combout\ = ( \key_debounce|is_LOW~4_combout\ & ( \key_debounce|is_LOW~3_combout\ & ( (\key_debounce|is_LOW~0_combout\ & (!\key_debounce|shift\(113) & (\key_debounce|is_LOW~2_combout\ & \key_debounce|is_LOW~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~0_combout\,
	datab => \key_debounce|ALT_INV_shift\(113),
	datac => \key_debounce|ALT_INV_is_LOW~2_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~1_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~4_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~3_combout\,
	combout => \key_debounce|is_LOW~5_combout\);

-- Location: MLABCELL_X87_Y14_N48
\key_debounce|is_LOW~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~14_combout\ = ( !\key_debounce|shift\(205) & ( !\key_debounce|shift\(193) & ( (!\key_debounce|shift\(197) & (!\key_debounce|shift\(201) & (!\key_debounce|shift\(185) & !\key_debounce|shift\(189)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(197),
	datab => \key_debounce|ALT_INV_shift\(201),
	datac => \key_debounce|ALT_INV_shift\(185),
	datad => \key_debounce|ALT_INV_shift\(189),
	datae => \key_debounce|ALT_INV_shift\(205),
	dataf => \key_debounce|ALT_INV_shift\(193),
	combout => \key_debounce|is_LOW~14_combout\);

-- Location: LABCELL_X85_Y12_N33
\key_debounce|is_LOW~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|is_LOW~20_combout\ = ( \key_debounce|is_LOW~5_combout\ & ( \key_debounce|is_LOW~14_combout\ & ( (\key_debounce|is_LOW~19_combout\ & (\key_debounce|is_LOW~12_combout\ & (\key_debounce|is_LOW~15_combout\ & \key_debounce|is_LOW~13_combout\))) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~19_combout\,
	datab => \key_debounce|ALT_INV_is_LOW~12_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~15_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~13_combout\,
	datae => \key_debounce|ALT_INV_is_LOW~5_combout\,
	dataf => \key_debounce|ALT_INV_is_LOW~14_combout\,
	combout => \key_debounce|is_LOW~20_combout\);

-- Location: MLABCELL_X78_Y15_N12
\key_debounce|output_deb~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~89_combout\ = ( \key_debounce|shift\(360) & ( \key_debounce|shift\(370) & ( (\key_debounce|shift\(364) & (\key_debounce|shift\(366) & (\key_debounce|shift\(368) & \key_debounce|shift\(362)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(364),
	datab => \key_debounce|ALT_INV_shift\(366),
	datac => \key_debounce|ALT_INV_shift\(368),
	datad => \key_debounce|ALT_INV_shift\(362),
	datae => \key_debounce|ALT_INV_shift\(360),
	dataf => \key_debounce|ALT_INV_shift\(370),
	combout => \key_debounce|output_deb~89_combout\);

-- Location: LABCELL_X81_Y14_N12
\key_debounce|output_deb~100\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~100_combout\ = ( \key_debounce|shift\(358) & ( (\key_debounce|shift\(356) & (\key_debounce|shift\(289) & (\key_debounce|shift\(293) & \key_debounce|shift\(297)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(356),
	datab => \key_debounce|ALT_INV_shift\(289),
	datac => \key_debounce|ALT_INV_shift\(293),
	datad => \key_debounce|ALT_INV_shift\(297),
	dataf => \key_debounce|ALT_INV_shift\(358),
	combout => \key_debounce|output_deb~100_combout\);

-- Location: LABCELL_X81_Y14_N6
\key_debounce|output_deb~99\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~99_combout\ = ( \key_debounce|shift\(257) & ( (\key_debounce|shift\(253) & (\key_debounce|shift\(255) & (\key_debounce|shift\(250) & \key_debounce|shift\(254)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(253),
	datab => \key_debounce|ALT_INV_shift\(255),
	datac => \key_debounce|ALT_INV_shift\(250),
	datad => \key_debounce|ALT_INV_shift\(254),
	dataf => \key_debounce|ALT_INV_shift\(257),
	combout => \key_debounce|output_deb~99_combout\);

-- Location: LABCELL_X79_Y14_N48
\key_debounce|output_deb~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~101_combout\ = ( \key_debounce|shift\(281) & ( (\key_debounce|shift\(265) & (\key_debounce|shift\(273) & (\key_debounce|shift\(269) & \key_debounce|shift\(277)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(265),
	datab => \key_debounce|ALT_INV_shift\(273),
	datac => \key_debounce|ALT_INV_shift\(269),
	datad => \key_debounce|ALT_INV_shift\(277),
	dataf => \key_debounce|ALT_INV_shift\(281),
	combout => \key_debounce|output_deb~101_combout\);

-- Location: LABCELL_X81_Y14_N48
\key_debounce|output_deb~102\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~102_combout\ = ( \key_debounce|output_deb~101_combout\ & ( \key_debounce|shift\(285) & ( (\key_debounce|shift\(261) & (\key_debounce|output_deb~100_combout\ & (\key_debounce|shift\(248) & \key_debounce|output_deb~99_combout\))) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(261),
	datab => \key_debounce|ALT_INV_output_deb~100_combout\,
	datac => \key_debounce|ALT_INV_shift\(248),
	datad => \key_debounce|ALT_INV_output_deb~99_combout\,
	datae => \key_debounce|ALT_INV_output_deb~101_combout\,
	dataf => \key_debounce|ALT_INV_shift\(285),
	combout => \key_debounce|output_deb~102_combout\);

-- Location: LABCELL_X83_Y15_N6
\key_debounce|output_deb~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~97_combout\ = ( \key_debounce|shift\(224) & ( \key_debounce|shift\(232) & ( (\key_debounce|shift\(228) & (\key_debounce|shift\(234) & (\key_debounce|shift\(226) & \key_debounce|shift\(230)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(228),
	datab => \key_debounce|ALT_INV_shift\(234),
	datac => \key_debounce|ALT_INV_shift\(226),
	datad => \key_debounce|ALT_INV_shift\(230),
	datae => \key_debounce|ALT_INV_shift\(224),
	dataf => \key_debounce|ALT_INV_shift\(232),
	combout => \key_debounce|output_deb~97_combout\);

-- Location: MLABCELL_X82_Y15_N12
\key_debounce|output_deb~98\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~98_combout\ = ( \key_debounce|shift\(244) & ( \key_debounce|shift\(242) & ( (\key_debounce|shift\(246) & (\key_debounce|shift\(236) & (\key_debounce|shift\(240) & \key_debounce|shift\(238)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(246),
	datab => \key_debounce|ALT_INV_shift\(236),
	datac => \key_debounce|ALT_INV_shift\(240),
	datad => \key_debounce|ALT_INV_shift\(238),
	datae => \key_debounce|ALT_INV_shift\(244),
	dataf => \key_debounce|ALT_INV_shift\(242),
	combout => \key_debounce|output_deb~98_combout\);

-- Location: LABCELL_X83_Y13_N42
\key_debounce|output_deb~96\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~96_combout\ = ( \key_debounce|shift\(218) & ( \key_debounce|shift\(214) & ( (\key_debounce|shift\(216) & (\key_debounce|shift\(220) & (\key_debounce|shift\(212) & \key_debounce|shift\(222)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(216),
	datab => \key_debounce|ALT_INV_shift\(220),
	datac => \key_debounce|ALT_INV_shift\(212),
	datad => \key_debounce|ALT_INV_shift\(222),
	datae => \key_debounce|ALT_INV_shift\(218),
	dataf => \key_debounce|ALT_INV_shift\(214),
	combout => \key_debounce|output_deb~96_combout\);

-- Location: MLABCELL_X84_Y15_N36
\key_debounce|output_deb~92\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~92_combout\ = ( \key_debounce|shift\(436) & ( \key_debounce|shift\(438) & ( (\key_debounce|shift\(379) & (\key_debounce|shift\(434) & (\key_debounce|shift\(444) & \key_debounce|shift\(440)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(379),
	datab => \key_debounce|ALT_INV_shift\(434),
	datac => \key_debounce|ALT_INV_shift\(444),
	datad => \key_debounce|ALT_INV_shift\(440),
	datae => \key_debounce|ALT_INV_shift\(436),
	dataf => \key_debounce|ALT_INV_shift\(438),
	combout => \key_debounce|output_deb~92_combout\);

-- Location: LABCELL_X85_Y17_N21
\key_debounce|output_deb~94\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~94_combout\ = ( \key_debounce|shift\(474) & ( (\key_debounce|shift\(449) & (\key_debounce|shift\(472) & (\key_debounce|shift\(470) & \key_debounce|shift\(453)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(449),
	datab => \key_debounce|ALT_INV_shift\(472),
	datac => \key_debounce|ALT_INV_shift\(470),
	datad => \key_debounce|ALT_INV_shift\(453),
	dataf => \key_debounce|ALT_INV_shift\(474),
	combout => \key_debounce|output_deb~94_combout\);

-- Location: LABCELL_X80_Y15_N12
\key_debounce|output_deb~91\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~91_combout\ = ( \key_debounce|shift\(393) & ( \key_debounce|shift\(385) & ( (\key_debounce|shift\(389) & (\key_debounce|shift\(401) & (\key_debounce|shift\(432) & \key_debounce|shift\(397)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(389),
	datab => \key_debounce|ALT_INV_shift\(401),
	datac => \key_debounce|ALT_INV_shift\(432),
	datad => \key_debounce|ALT_INV_shift\(397),
	datae => \key_debounce|ALT_INV_shift\(393),
	dataf => \key_debounce|ALT_INV_shift\(385),
	combout => \key_debounce|output_deb~91_combout\);

-- Location: MLABCELL_X84_Y15_N0
\key_debounce|output_deb~90\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~90_combout\ = ( \key_debounce|shift\(378) & ( \key_debounce|shift\(376) & ( (\key_debounce|shift\(381) & (\key_debounce|shift\(374) & (\key_debounce|shift\(372) & \key_debounce|shift\(380)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(381),
	datab => \key_debounce|ALT_INV_shift\(374),
	datac => \key_debounce|ALT_INV_shift\(372),
	datad => \key_debounce|ALT_INV_shift\(380),
	datae => \key_debounce|ALT_INV_shift\(378),
	dataf => \key_debounce|ALT_INV_shift\(376),
	combout => \key_debounce|output_deb~90_combout\);

-- Location: MLABCELL_X87_Y15_N42
\key_debounce|output_deb~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~93_combout\ = ( \key_debounce|shift\(481) & ( \key_debounce|shift\(493) & ( (\key_debounce|shift\(498) & (\key_debounce|shift\(490) & (\key_debounce|shift\(477) & \key_debounce|shift\(488)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(498),
	datab => \key_debounce|ALT_INV_shift\(490),
	datac => \key_debounce|ALT_INV_shift\(477),
	datad => \key_debounce|ALT_INV_shift\(488),
	datae => \key_debounce|ALT_INV_shift\(481),
	dataf => \key_debounce|ALT_INV_shift\(493),
	combout => \key_debounce|output_deb~93_combout\);

-- Location: MLABCELL_X84_Y15_N42
\key_debounce|output_deb~95\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~95_combout\ = ( \key_debounce|output_deb~90_combout\ & ( \key_debounce|output_deb~93_combout\ & ( (\key_debounce|output_deb~92_combout\ & (\key_debounce|output_deb~94_combout\ & (\key_debounce|shift\(445) & 
-- \key_debounce|output_deb~91_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~92_combout\,
	datab => \key_debounce|ALT_INV_output_deb~94_combout\,
	datac => \key_debounce|ALT_INV_shift\(445),
	datad => \key_debounce|ALT_INV_output_deb~91_combout\,
	datae => \key_debounce|ALT_INV_output_deb~90_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~93_combout\,
	combout => \key_debounce|output_deb~95_combout\);

-- Location: MLABCELL_X82_Y15_N48
\key_debounce|output_deb~103\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~103_combout\ = ( \key_debounce|output_deb~96_combout\ & ( \key_debounce|output_deb~95_combout\ & ( (\key_debounce|output_deb~89_combout\ & (\key_debounce|output_deb~102_combout\ & (\key_debounce|output_deb~97_combout\ & 
-- \key_debounce|output_deb~98_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~89_combout\,
	datab => \key_debounce|ALT_INV_output_deb~102_combout\,
	datac => \key_debounce|ALT_INV_output_deb~97_combout\,
	datad => \key_debounce|ALT_INV_output_deb~98_combout\,
	datae => \key_debounce|ALT_INV_output_deb~96_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~95_combout\,
	combout => \key_debounce|output_deb~103_combout\);

-- Location: MLABCELL_X82_Y12_N36
\key_debounce|output_deb~83\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~83_combout\ = ( \key_debounce|shift\(13) & ( (\key_debounce|shift\(17) & \key_debounce|shift\(9)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(17),
	datab => \key_debounce|ALT_INV_shift\(9),
	dataf => \key_debounce|ALT_INV_shift\(13),
	combout => \key_debounce|output_deb~83_combout\);

-- Location: LABCELL_X83_Y11_N6
\key_debounce|output_deb~86\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~86_combout\ = ( \key_debounce|shift\(206) & ( (\key_debounce|shift\(208) & (\key_debounce|shift\(204) & (\key_debounce|shift\(202) & \key_debounce|shift\(210)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(208),
	datab => \key_debounce|ALT_INV_shift\(204),
	datac => \key_debounce|ALT_INV_shift\(202),
	datad => \key_debounce|ALT_INV_shift\(210),
	dataf => \key_debounce|ALT_INV_shift\(206),
	combout => \key_debounce|output_deb~86_combout\);

-- Location: LABCELL_X83_Y11_N0
\key_debounce|output_deb~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~85_combout\ = ( \key_debounce|shift\(57) & ( \key_debounce|shift\(65) & ( (\key_debounce|shift\(53) & (\key_debounce|shift\(49) & (\key_debounce|shift\(45) & \key_debounce|shift\(61)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(53),
	datab => \key_debounce|ALT_INV_shift\(49),
	datac => \key_debounce|ALT_INV_shift\(45),
	datad => \key_debounce|ALT_INV_shift\(61),
	datae => \key_debounce|ALT_INV_shift\(57),
	dataf => \key_debounce|ALT_INV_shift\(65),
	combout => \key_debounce|output_deb~85_combout\);

-- Location: LABCELL_X80_Y10_N12
\key_debounce|output_deb~84\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~84_combout\ = ( \key_debounce|shift\(33) & ( \key_debounce|shift\(41) & ( (\key_debounce|shift\(29) & (\key_debounce|shift\(25) & (\key_debounce|shift\(21) & \key_debounce|shift\(37)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(29),
	datab => \key_debounce|ALT_INV_shift\(25),
	datac => \key_debounce|ALT_INV_shift\(21),
	datad => \key_debounce|ALT_INV_shift\(37),
	datae => \key_debounce|ALT_INV_shift\(33),
	dataf => \key_debounce|ALT_INV_shift\(41),
	combout => \key_debounce|output_deb~84_combout\);

-- Location: LABCELL_X83_Y11_N15
\key_debounce|output_deb~87\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~87_combout\ = ( \key_debounce|shift\(77) & ( (\key_debounce|shift\(85) & (\key_debounce|shift\(89) & (\key_debounce|shift\(81) & \key_debounce|shift\(73)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(85),
	datab => \key_debounce|ALT_INV_shift\(89),
	datac => \key_debounce|ALT_INV_shift\(81),
	datad => \key_debounce|ALT_INV_shift\(73),
	dataf => \key_debounce|ALT_INV_shift\(77),
	combout => \key_debounce|output_deb~87_combout\);

-- Location: LABCELL_X83_Y11_N42
\key_debounce|output_deb~88\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~88_combout\ = ( \key_debounce|output_deb~84_combout\ & ( \key_debounce|output_deb~87_combout\ & ( (\key_debounce|shift\(69) & (\key_debounce|output_deb~86_combout\ & (\key_debounce|output_deb~85_combout\ & 
-- \key_debounce|shift\(93)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(69),
	datab => \key_debounce|ALT_INV_output_deb~86_combout\,
	datac => \key_debounce|ALT_INV_output_deb~85_combout\,
	datad => \key_debounce|ALT_INV_shift\(93),
	datae => \key_debounce|ALT_INV_output_deb~84_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~87_combout\,
	combout => \key_debounce|output_deb~88_combout\);

-- Location: LABCELL_X83_Y10_N48
\key_debounce|output_deb~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~25_combout\ = ( \key_debounce|shift\(50) & ( (\key_debounce|shift\(46) & (\key_debounce|shift\(48) & (\key_debounce|shift\(44) & \key_debounce|shift\(42)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(46),
	datab => \key_debounce|ALT_INV_shift\(48),
	datac => \key_debounce|ALT_INV_shift\(44),
	datad => \key_debounce|ALT_INV_shift\(42),
	dataf => \key_debounce|ALT_INV_shift\(50),
	combout => \key_debounce|output_deb~25_combout\);

-- Location: LABCELL_X80_Y10_N6
\key_debounce|output_deb~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~23_combout\ = ( \key_debounce|shift\(34) & ( \key_debounce|shift\(38) & ( (\key_debounce|shift\(30) & (\key_debounce|shift\(32) & (\key_debounce|shift\(28) & \key_debounce|shift\(36)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(30),
	datab => \key_debounce|ALT_INV_shift\(32),
	datac => \key_debounce|ALT_INV_shift\(28),
	datad => \key_debounce|ALT_INV_shift\(36),
	datae => \key_debounce|ALT_INV_shift\(34),
	dataf => \key_debounce|ALT_INV_shift\(38),
	combout => \key_debounce|output_deb~23_combout\);

-- Location: MLABCELL_X82_Y12_N27
\key_debounce|output_deb~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~21_combout\ = ( \key_debounce|shift\(10) & ( (\key_debounce|shift\(8) & (\key_debounce|shift\(14) & \key_debounce|shift\(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(8),
	datac => \key_debounce|ALT_INV_shift\(14),
	datad => \key_debounce|ALT_INV_shift\(12),
	dataf => \key_debounce|ALT_INV_shift\(10),
	combout => \key_debounce|output_deb~21_combout\);

-- Location: LABCELL_X80_Y12_N12
\key_debounce|output_deb~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~22_combout\ = ( \key_debounce|shift\(16) & ( \key_debounce|shift\(20) & ( (\key_debounce|shift\(22) & (\key_debounce|shift\(26) & (\key_debounce|shift\(24) & \key_debounce|shift\(18)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(22),
	datab => \key_debounce|ALT_INV_shift\(26),
	datac => \key_debounce|ALT_INV_shift\(24),
	datad => \key_debounce|ALT_INV_shift\(18),
	datae => \key_debounce|ALT_INV_shift\(16),
	dataf => \key_debounce|ALT_INV_shift\(20),
	combout => \key_debounce|output_deb~22_combout\);

-- Location: MLABCELL_X84_Y10_N12
\key_debounce|output_deb~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~24_combout\ = ( \key_debounce|shift\(52) & ( \key_debounce|shift\(62) & ( (\key_debounce|shift\(56) & (\key_debounce|shift\(60) & (\key_debounce|shift\(54) & \key_debounce|shift\(58)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(56),
	datab => \key_debounce|ALT_INV_shift\(60),
	datac => \key_debounce|ALT_INV_shift\(54),
	datad => \key_debounce|ALT_INV_shift\(58),
	datae => \key_debounce|ALT_INV_shift\(52),
	dataf => \key_debounce|ALT_INV_shift\(62),
	combout => \key_debounce|output_deb~24_combout\);

-- Location: LABCELL_X80_Y12_N18
\key_debounce|output_deb~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~26_combout\ = ( \key_debounce|shift\(40) & ( \key_debounce|output_deb~24_combout\ & ( (\key_debounce|output_deb~25_combout\ & (\key_debounce|output_deb~23_combout\ & (\key_debounce|output_deb~21_combout\ & 
-- \key_debounce|output_deb~22_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~25_combout\,
	datab => \key_debounce|ALT_INV_output_deb~23_combout\,
	datac => \key_debounce|ALT_INV_output_deb~21_combout\,
	datad => \key_debounce|ALT_INV_output_deb~22_combout\,
	datae => \key_debounce|ALT_INV_shift\(40),
	dataf => \key_debounce|ALT_INV_output_deb~24_combout\,
	combout => \key_debounce|output_deb~26_combout\);

-- Location: LABCELL_X80_Y11_N42
\key_debounce|output_deb~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~45_combout\ = ( \key_debounce|shift\(107) & ( (\key_debounce|shift\(115) & (\key_debounce|shift\(119) & (\key_debounce|shift\(111) & \key_debounce|shift\(103)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(115),
	datab => \key_debounce|ALT_INV_shift\(119),
	datac => \key_debounce|ALT_INV_shift\(111),
	datad => \key_debounce|ALT_INV_shift\(103),
	dataf => \key_debounce|ALT_INV_shift\(107),
	combout => \key_debounce|output_deb~45_combout\);

-- Location: LABCELL_X80_Y13_N6
\key_debounce|output_deb~44\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~44_combout\ = ( \key_debounce|shift\(127) & ( \key_debounce|shift\(131) & ( (\key_debounce|shift\(139) & (\key_debounce|shift\(123) & (\key_debounce|shift\(135) & \key_debounce|shift\(143)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(139),
	datab => \key_debounce|ALT_INV_shift\(123),
	datac => \key_debounce|ALT_INV_shift\(135),
	datad => \key_debounce|ALT_INV_shift\(143),
	datae => \key_debounce|ALT_INV_shift\(127),
	dataf => \key_debounce|ALT_INV_shift\(131),
	combout => \key_debounce|output_deb~44_combout\);

-- Location: LABCELL_X81_Y11_N6
\key_debounce|output_deb~43\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~43_combout\ = ( \key_debounce|shift\(67) & ( \key_debounce|shift\(87) & ( (\key_debounce|shift\(91) & (\key_debounce|shift\(83) & (\key_debounce|shift\(75) & \key_debounce|shift\(95)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(91),
	datab => \key_debounce|ALT_INV_shift\(83),
	datac => \key_debounce|ALT_INV_shift\(75),
	datad => \key_debounce|ALT_INV_shift\(95),
	datae => \key_debounce|ALT_INV_shift\(67),
	dataf => \key_debounce|ALT_INV_shift\(87),
	combout => \key_debounce|output_deb~43_combout\);

-- Location: LABCELL_X81_Y11_N0
\key_debounce|output_deb~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~41_combout\ = ( \key_debounce|shift\(443) & ( (\key_debounce|shift\(491) & (\key_debounce|shift\(251) & (\key_debounce|shift\(475) & \key_debounce|shift\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(491),
	datab => \key_debounce|ALT_INV_shift\(251),
	datac => \key_debounce|ALT_INV_shift\(475),
	datad => \key_debounce|ALT_INV_shift\(1),
	dataf => \key_debounce|ALT_INV_shift\(443),
	combout => \key_debounce|output_deb~41_combout\);

-- Location: MLABCELL_X84_Y10_N18
\key_debounce|output_deb~42\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~42_combout\ = ( \key_debounce|shift\(27) & ( (\key_debounce|shift\(59) & (\key_debounce|shift\(43) & (\key_debounce|shift\(35) & \key_debounce|shift\(51)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(59),
	datab => \key_debounce|ALT_INV_shift\(43),
	datac => \key_debounce|ALT_INV_shift\(35),
	datad => \key_debounce|ALT_INV_shift\(51),
	dataf => \key_debounce|ALT_INV_shift\(27),
	combout => \key_debounce|output_deb~42_combout\);

-- Location: LABCELL_X81_Y11_N42
\key_debounce|output_deb~46\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~46_combout\ = ( \key_debounce|output_deb~41_combout\ & ( \key_debounce|output_deb~42_combout\ & ( (\key_debounce|shift\(99) & (\key_debounce|output_deb~45_combout\ & (\key_debounce|output_deb~44_combout\ & 
-- \key_debounce|output_deb~43_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(99),
	datab => \key_debounce|ALT_INV_output_deb~45_combout\,
	datac => \key_debounce|ALT_INV_output_deb~44_combout\,
	datad => \key_debounce|ALT_INV_output_deb~43_combout\,
	datae => \key_debounce|ALT_INV_output_deb~41_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~42_combout\,
	combout => \key_debounce|output_deb~46_combout\);

-- Location: LABCELL_X81_Y16_N42
\key_debounce|output_deb~47\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~47_combout\ = ( \key_debounce|shift\(319) & ( \key_debounce|shift\(327) & ( (\key_debounce|shift\(331) & (\key_debounce|shift\(335) & (\key_debounce|shift\(323) & \key_debounce|shift\(339)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(331),
	datab => \key_debounce|ALT_INV_shift\(335),
	datac => \key_debounce|ALT_INV_shift\(323),
	datad => \key_debounce|ALT_INV_shift\(339),
	datae => \key_debounce|ALT_INV_shift\(319),
	dataf => \key_debounce|ALT_INV_shift\(327),
	combout => \key_debounce|output_deb~47_combout\);

-- Location: MLABCELL_X82_Y17_N36
\key_debounce|output_deb~50\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~50_combout\ = ( \key_debounce|shift\(419) & ( \key_debounce|shift\(423) & ( (\key_debounce|shift\(411) & (\key_debounce|shift\(415) & (\key_debounce|shift\(427) & \key_debounce|shift\(407)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(411),
	datab => \key_debounce|ALT_INV_shift\(415),
	datac => \key_debounce|ALT_INV_shift\(427),
	datad => \key_debounce|ALT_INV_shift\(407),
	datae => \key_debounce|ALT_INV_shift\(419),
	dataf => \key_debounce|ALT_INV_shift\(423),
	combout => \key_debounce|output_deb~50_combout\);

-- Location: LABCELL_X79_Y15_N0
\key_debounce|output_deb~48\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~48_combout\ = ( \key_debounce|shift\(351) & ( \key_debounce|shift\(363) & ( (\key_debounce|shift\(355) & (\key_debounce|shift\(359) & (\key_debounce|shift\(347) & \key_debounce|shift\(343)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(355),
	datab => \key_debounce|ALT_INV_shift\(359),
	datac => \key_debounce|ALT_INV_shift\(347),
	datad => \key_debounce|ALT_INV_shift\(343),
	datae => \key_debounce|ALT_INV_shift\(351),
	dataf => \key_debounce|ALT_INV_shift\(363),
	combout => \key_debounce|output_deb~48_combout\);

-- Location: MLABCELL_X84_Y16_N12
\key_debounce|output_deb~52\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~52_combout\ = ( \key_debounce|shift\(435) & ( \key_debounce|shift\(459) & ( (\key_debounce|shift\(451) & (\key_debounce|shift\(431) & (\key_debounce|shift\(455) & \key_debounce|shift\(439)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(451),
	datab => \key_debounce|ALT_INV_shift\(431),
	datac => \key_debounce|ALT_INV_shift\(455),
	datad => \key_debounce|ALT_INV_shift\(439),
	datae => \key_debounce|ALT_INV_shift\(435),
	dataf => \key_debounce|ALT_INV_shift\(459),
	combout => \key_debounce|output_deb~52_combout\);

-- Location: LABCELL_X79_Y15_N36
\key_debounce|output_deb~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~49_combout\ = ( \key_debounce|shift\(395) & ( \key_debounce|shift\(387) & ( (\key_debounce|shift\(403) & (\key_debounce|shift\(367) & (\key_debounce|shift\(371) & \key_debounce|shift\(375)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(403),
	datab => \key_debounce|ALT_INV_shift\(367),
	datac => \key_debounce|ALT_INV_shift\(371),
	datad => \key_debounce|ALT_INV_shift\(375),
	datae => \key_debounce|ALT_INV_shift\(395),
	dataf => \key_debounce|ALT_INV_shift\(387),
	combout => \key_debounce|output_deb~49_combout\);

-- Location: LABCELL_X85_Y17_N42
\key_debounce|output_deb~51\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~51_combout\ = ( \key_debounce|shift\(467) & ( \key_debounce|shift\(495) & ( (\key_debounce|shift\(463) & (\key_debounce|shift\(487) & (\key_debounce|shift\(483) & \key_debounce|shift\(471)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(463),
	datab => \key_debounce|ALT_INV_shift\(487),
	datac => \key_debounce|ALT_INV_shift\(483),
	datad => \key_debounce|ALT_INV_shift\(471),
	datae => \key_debounce|ALT_INV_shift\(467),
	dataf => \key_debounce|ALT_INV_shift\(495),
	combout => \key_debounce|output_deb~51_combout\);

-- Location: LABCELL_X79_Y15_N42
\key_debounce|output_deb~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~53_combout\ = ( \key_debounce|output_deb~49_combout\ & ( \key_debounce|output_deb~51_combout\ & ( (\key_debounce|output_deb~47_combout\ & (\key_debounce|output_deb~50_combout\ & (\key_debounce|output_deb~48_combout\ & 
-- \key_debounce|output_deb~52_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~47_combout\,
	datab => \key_debounce|ALT_INV_output_deb~50_combout\,
	datac => \key_debounce|ALT_INV_output_deb~48_combout\,
	datad => \key_debounce|ALT_INV_output_deb~52_combout\,
	datae => \key_debounce|ALT_INV_output_deb~49_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~51_combout\,
	combout => \key_debounce|output_deb~53_combout\);

-- Location: LABCELL_X81_Y15_N18
\key_debounce|output_deb~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~28_combout\ = ( \key_debounce|shift\(386) & ( \key_debounce|shift\(384) & ( (\key_debounce|shift\(304) & (\key_debounce|shift\(302) & (\key_debounce|shift\(300) & \key_debounce|shift\(382)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(304),
	datab => \key_debounce|ALT_INV_shift\(302),
	datac => \key_debounce|ALT_INV_shift\(300),
	datad => \key_debounce|ALT_INV_shift\(382),
	datae => \key_debounce|ALT_INV_shift\(386),
	dataf => \key_debounce|ALT_INV_shift\(384),
	combout => \key_debounce|output_deb~28_combout\);

-- Location: LABCELL_X81_Y15_N42
\key_debounce|output_deb~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~27_combout\ = ( \key_debounce|shift\(292) & ( \key_debounce|shift\(294) & ( (\key_debounce|shift\(298) & (\key_debounce|shift\(288) & (\key_debounce|shift\(290) & \key_debounce|shift\(296)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(298),
	datab => \key_debounce|ALT_INV_shift\(288),
	datac => \key_debounce|ALT_INV_shift\(290),
	datad => \key_debounce|ALT_INV_shift\(296),
	datae => \key_debounce|ALT_INV_shift\(292),
	dataf => \key_debounce|ALT_INV_shift\(294),
	combout => \key_debounce|output_deb~27_combout\);

-- Location: LABCELL_X81_Y15_N54
\key_debounce|output_deb~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~30_combout\ = ( \key_debounce|shift\(402) & ( \key_debounce|shift\(450) & ( (\key_debounce|shift\(446) & (\key_debounce|shift\(448) & (\key_debounce|shift\(404) & \key_debounce|shift\(400)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(446),
	datab => \key_debounce|ALT_INV_shift\(448),
	datac => \key_debounce|ALT_INV_shift\(404),
	datad => \key_debounce|ALT_INV_shift\(400),
	datae => \key_debounce|ALT_INV_shift\(402),
	dataf => \key_debounce|ALT_INV_shift\(450),
	combout => \key_debounce|output_deb~30_combout\);

-- Location: MLABCELL_X84_Y16_N6
\key_debounce|output_deb~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~32_combout\ = ( \key_debounce|shift\(478) & ( \key_debounce|shift\(454) & ( (\key_debounce|shift\(480) & (\key_debounce|shift\(456) & (\key_debounce|shift\(452) & \key_debounce|shift\(476)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(480),
	datab => \key_debounce|ALT_INV_shift\(456),
	datac => \key_debounce|ALT_INV_shift\(452),
	datad => \key_debounce|ALT_INV_shift\(476),
	datae => \key_debounce|ALT_INV_shift\(478),
	dataf => \key_debounce|ALT_INV_shift\(454),
	combout => \key_debounce|output_deb~32_combout\);

-- Location: MLABCELL_X87_Y15_N36
\key_debounce|output_deb~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~31_combout\ = ( \key_debounce|shift\(492) & ( \key_debounce|shift\(499) & ( (\key_debounce|shift\(5) & (\key_debounce|shift\(494) & (\key_debounce|shift\(442) & \key_debounce|shift\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(5),
	datab => \key_debounce|ALT_INV_shift\(494),
	datac => \key_debounce|ALT_INV_shift\(442),
	datad => \key_debounce|ALT_INV_shift\(2),
	datae => \key_debounce|ALT_INV_shift\(492),
	dataf => \key_debounce|ALT_INV_shift\(499),
	combout => \key_debounce|output_deb~31_combout\);

-- Location: LABCELL_X80_Y15_N36
\key_debounce|output_deb~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~29_combout\ = ( \key_debounce|shift\(394) & ( \key_debounce|shift\(396) & ( (\key_debounce|shift\(398) & (\key_debounce|shift\(390) & (\key_debounce|shift\(388) & \key_debounce|shift\(392)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(398),
	datab => \key_debounce|ALT_INV_shift\(390),
	datac => \key_debounce|ALT_INV_shift\(388),
	datad => \key_debounce|ALT_INV_shift\(392),
	datae => \key_debounce|ALT_INV_shift\(394),
	dataf => \key_debounce|ALT_INV_shift\(396),
	combout => \key_debounce|output_deb~29_combout\);

-- Location: LABCELL_X81_Y15_N0
\key_debounce|output_deb~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~33_combout\ = ( \key_debounce|output_deb~31_combout\ & ( \key_debounce|output_deb~29_combout\ & ( (\key_debounce|output_deb~28_combout\ & (\key_debounce|output_deb~27_combout\ & (\key_debounce|output_deb~30_combout\ & 
-- \key_debounce|output_deb~32_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~28_combout\,
	datab => \key_debounce|ALT_INV_output_deb~27_combout\,
	datac => \key_debounce|ALT_INV_output_deb~30_combout\,
	datad => \key_debounce|ALT_INV_output_deb~32_combout\,
	datae => \key_debounce|ALT_INV_output_deb~31_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~29_combout\,
	combout => \key_debounce|output_deb~33_combout\);

-- Location: LABCELL_X80_Y14_N42
\key_debounce|output_deb~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~37_combout\ = ( \key_debounce|shift\(256) & ( \key_debounce|shift\(252) & ( (\key_debounce|shift\(260) & (\key_debounce|shift\(258) & (\key_debounce|shift\(262) & \key_debounce|shift\(100)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(260),
	datab => \key_debounce|ALT_INV_shift\(258),
	datac => \key_debounce|ALT_INV_shift\(262),
	datad => \key_debounce|ALT_INV_shift\(100),
	datae => \key_debounce|ALT_INV_shift\(256),
	dataf => \key_debounce|ALT_INV_shift\(252),
	combout => \key_debounce|output_deb~37_combout\);

-- Location: MLABCELL_X78_Y14_N48
\key_debounce|output_deb~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~38_combout\ = ( \key_debounce|shift\(276) & ( \key_debounce|shift\(280) & ( (\key_debounce|shift\(282) & (\key_debounce|shift\(284) & (\key_debounce|shift\(286) & \key_debounce|shift\(278)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(282),
	datab => \key_debounce|ALT_INV_shift\(284),
	datac => \key_debounce|ALT_INV_shift\(286),
	datad => \key_debounce|ALT_INV_shift\(278),
	datae => \key_debounce|ALT_INV_shift\(276),
	dataf => \key_debounce|ALT_INV_shift\(280),
	combout => \key_debounce|output_deb~38_combout\);

-- Location: LABCELL_X79_Y14_N12
\key_debounce|output_deb~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~39_combout\ = ( \key_debounce|shift\(268) & ( \key_debounce|shift\(274) & ( (\key_debounce|shift\(270) & (\key_debounce|shift\(264) & (\key_debounce|shift\(266) & \key_debounce|shift\(272)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(270),
	datab => \key_debounce|ALT_INV_shift\(264),
	datac => \key_debounce|ALT_INV_shift\(266),
	datad => \key_debounce|ALT_INV_shift\(272),
	datae => \key_debounce|ALT_INV_shift\(268),
	dataf => \key_debounce|ALT_INV_shift\(274),
	combout => \key_debounce|output_deb~39_combout\);

-- Location: MLABCELL_X82_Y11_N42
\key_debounce|output_deb~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~36_combout\ = ( \key_debounce|shift\(98) & ( \key_debounce|shift\(94) & ( (\key_debounce|shift\(96) & (\key_debounce|shift\(88) & (\key_debounce|shift\(90) & \key_debounce|shift\(92)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(96),
	datab => \key_debounce|ALT_INV_shift\(88),
	datac => \key_debounce|ALT_INV_shift\(90),
	datad => \key_debounce|ALT_INV_shift\(92),
	datae => \key_debounce|ALT_INV_shift\(98),
	dataf => \key_debounce|ALT_INV_shift\(94),
	combout => \key_debounce|output_deb~36_combout\);

-- Location: LABCELL_X79_Y11_N0
\key_debounce|output_deb~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~34_combout\ = ( \key_debounce|shift\(64) & ( \key_debounce|shift\(68) & ( (\key_debounce|shift\(72) & (\key_debounce|shift\(66) & (\key_debounce|shift\(70) & \key_debounce|shift\(74)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(72),
	datab => \key_debounce|ALT_INV_shift\(66),
	datac => \key_debounce|ALT_INV_shift\(70),
	datad => \key_debounce|ALT_INV_shift\(74),
	datae => \key_debounce|ALT_INV_shift\(64),
	dataf => \key_debounce|ALT_INV_shift\(68),
	combout => \key_debounce|output_deb~34_combout\);

-- Location: MLABCELL_X82_Y11_N6
\key_debounce|output_deb~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~35_combout\ = ( \key_debounce|shift\(86) & ( \key_debounce|shift\(80) & ( (\key_debounce|shift\(78) & (\key_debounce|shift\(84) & (\key_debounce|shift\(82) & \key_debounce|shift\(76)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(78),
	datab => \key_debounce|ALT_INV_shift\(84),
	datac => \key_debounce|ALT_INV_shift\(82),
	datad => \key_debounce|ALT_INV_shift\(76),
	datae => \key_debounce|ALT_INV_shift\(86),
	dataf => \key_debounce|ALT_INV_shift\(80),
	combout => \key_debounce|output_deb~35_combout\);

-- Location: LABCELL_X79_Y11_N36
\key_debounce|output_deb~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~40_combout\ = ( \key_debounce|output_deb~34_combout\ & ( \key_debounce|output_deb~35_combout\ & ( (\key_debounce|output_deb~37_combout\ & (\key_debounce|output_deb~38_combout\ & (\key_debounce|output_deb~39_combout\ & 
-- \key_debounce|output_deb~36_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~37_combout\,
	datab => \key_debounce|ALT_INV_output_deb~38_combout\,
	datac => \key_debounce|ALT_INV_output_deb~39_combout\,
	datad => \key_debounce|ALT_INV_output_deb~36_combout\,
	datae => \key_debounce|ALT_INV_output_deb~34_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~35_combout\,
	combout => \key_debounce|output_deb~40_combout\);

-- Location: MLABCELL_X82_Y14_N48
\key_debounce|output_deb~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~57_combout\ = ( \key_debounce|shift\(223) & ( \key_debounce|shift\(219) & ( (\key_debounce|shift\(239) & (\key_debounce|shift\(231) & (\key_debounce|shift\(227) & \key_debounce|shift\(235)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(239),
	datab => \key_debounce|ALT_INV_shift\(231),
	datac => \key_debounce|ALT_INV_shift\(227),
	datad => \key_debounce|ALT_INV_shift\(235),
	datae => \key_debounce|ALT_INV_shift\(223),
	dataf => \key_debounce|ALT_INV_shift\(219),
	combout => \key_debounce|output_deb~57_combout\);

-- Location: MLABCELL_X82_Y14_N42
\key_debounce|output_deb~55\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~55_combout\ = ( \key_debounce|shift\(187) & ( \key_debounce|shift\(191) & ( (\key_debounce|shift\(175) & (\key_debounce|shift\(183) & (\key_debounce|shift\(171) & \key_debounce|shift\(179)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(175),
	datab => \key_debounce|ALT_INV_shift\(183),
	datac => \key_debounce|ALT_INV_shift\(171),
	datad => \key_debounce|ALT_INV_shift\(179),
	datae => \key_debounce|ALT_INV_shift\(187),
	dataf => \key_debounce|ALT_INV_shift\(191),
	combout => \key_debounce|output_deb~55_combout\);

-- Location: MLABCELL_X82_Y14_N54
\key_debounce|output_deb~59\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~59_combout\ = ( \key_debounce|shift\(291) & ( \key_debounce|shift\(247) & ( (\key_debounce|shift\(243) & (\key_debounce|shift\(283) & (\key_debounce|shift\(267) & \key_debounce|shift\(275)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(243),
	datab => \key_debounce|ALT_INV_shift\(283),
	datac => \key_debounce|ALT_INV_shift\(267),
	datad => \key_debounce|ALT_INV_shift\(275),
	datae => \key_debounce|ALT_INV_shift\(291),
	dataf => \key_debounce|ALT_INV_shift\(247),
	combout => \key_debounce|output_deb~59_combout\);

-- Location: LABCELL_X83_Y16_N12
\key_debounce|output_deb~58\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~58_combout\ = ( \key_debounce|shift\(303) & ( \key_debounce|shift\(315) & ( (\key_debounce|shift\(299) & (\key_debounce|shift\(307) & (\key_debounce|shift\(311) & \key_debounce|shift\(295)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(299),
	datab => \key_debounce|ALT_INV_shift\(307),
	datac => \key_debounce|ALT_INV_shift\(311),
	datad => \key_debounce|ALT_INV_shift\(295),
	datae => \key_debounce|ALT_INV_shift\(303),
	dataf => \key_debounce|ALT_INV_shift\(315),
	combout => \key_debounce|output_deb~58_combout\);

-- Location: LABCELL_X81_Y13_N6
\key_debounce|output_deb~54\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~54_combout\ = ( \key_debounce|shift\(167) & ( \key_debounce|shift\(147) & ( (\key_debounce|shift\(155) & (\key_debounce|shift\(151) & (\key_debounce|shift\(159) & \key_debounce|shift\(163)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(155),
	datab => \key_debounce|ALT_INV_shift\(151),
	datac => \key_debounce|ALT_INV_shift\(159),
	datad => \key_debounce|ALT_INV_shift\(163),
	datae => \key_debounce|ALT_INV_shift\(167),
	dataf => \key_debounce|ALT_INV_shift\(147),
	combout => \key_debounce|output_deb~54_combout\);

-- Location: MLABCELL_X84_Y13_N12
\key_debounce|output_deb~56\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~56_combout\ = ( \key_debounce|shift\(203) & ( \key_debounce|shift\(195) & ( (\key_debounce|shift\(199) & (\key_debounce|shift\(207) & (\key_debounce|shift\(215) & \key_debounce|shift\(211)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(199),
	datab => \key_debounce|ALT_INV_shift\(207),
	datac => \key_debounce|ALT_INV_shift\(215),
	datad => \key_debounce|ALT_INV_shift\(211),
	datae => \key_debounce|ALT_INV_shift\(203),
	dataf => \key_debounce|ALT_INV_shift\(195),
	combout => \key_debounce|output_deb~56_combout\);

-- Location: MLABCELL_X82_Y14_N30
\key_debounce|output_deb~60\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~60_combout\ = ( \key_debounce|output_deb~54_combout\ & ( \key_debounce|output_deb~56_combout\ & ( (\key_debounce|output_deb~57_combout\ & (\key_debounce|output_deb~55_combout\ & (\key_debounce|output_deb~59_combout\ & 
-- \key_debounce|output_deb~58_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~57_combout\,
	datab => \key_debounce|ALT_INV_output_deb~55_combout\,
	datac => \key_debounce|ALT_INV_output_deb~59_combout\,
	datad => \key_debounce|ALT_INV_output_deb~58_combout\,
	datae => \key_debounce|ALT_INV_output_deb~54_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~56_combout\,
	combout => \key_debounce|output_deb~60_combout\);

-- Location: LABCELL_X79_Y11_N42
\key_debounce|output_deb~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~61_combout\ = ( \key_debounce|output_deb~40_combout\ & ( \key_debounce|output_deb~60_combout\ & ( (\key_debounce|output_deb~26_combout\ & (\key_debounce|output_deb~46_combout\ & (\key_debounce|output_deb~53_combout\ & 
-- \key_debounce|output_deb~33_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~26_combout\,
	datab => \key_debounce|ALT_INV_output_deb~46_combout\,
	datac => \key_debounce|ALT_INV_output_deb~53_combout\,
	datad => \key_debounce|ALT_INV_output_deb~33_combout\,
	datae => \key_debounce|ALT_INV_output_deb~40_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~60_combout\,
	combout => \key_debounce|output_deb~61_combout\);

-- Location: LABCELL_X83_Y14_N54
\key_debounce|output_deb~75\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~75_combout\ = ( \key_debounce|shift\(158) & ( \key_debounce|shift\(162) & ( (\key_debounce|shift\(166) & (\key_debounce|shift\(164) & (\key_debounce|shift\(160) & \key_debounce|shift\(168)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(166),
	datab => \key_debounce|ALT_INV_shift\(164),
	datac => \key_debounce|ALT_INV_shift\(160),
	datad => \key_debounce|ALT_INV_shift\(168),
	datae => \key_debounce|ALT_INV_shift\(158),
	dataf => \key_debounce|ALT_INV_shift\(162),
	combout => \key_debounce|output_deb~75_combout\);

-- Location: MLABCELL_X82_Y17_N12
\key_debounce|output_deb~70\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~70_combout\ = ( \key_debounce|shift\(416) & ( \key_debounce|shift\(408) & ( (\key_debounce|shift\(410) & (\key_debounce|shift\(412) & (\key_debounce|shift\(418) & \key_debounce|shift\(414)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(410),
	datab => \key_debounce|ALT_INV_shift\(412),
	datac => \key_debounce|ALT_INV_shift\(418),
	datad => \key_debounce|ALT_INV_shift\(414),
	datae => \key_debounce|ALT_INV_shift\(416),
	dataf => \key_debounce|ALT_INV_shift\(408),
	combout => \key_debounce|output_deb~70_combout\);

-- Location: MLABCELL_X84_Y17_N12
\key_debounce|output_deb~72\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~72_combout\ = ( \key_debounce|shift\(6) & ( \key_debounce|shift\(486) & ( (\key_debounce|shift\(496) & (\key_debounce|shift\(482) & (\key_debounce|shift\(484) & \key_debounce|shift\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(496),
	datab => \key_debounce|ALT_INV_shift\(482),
	datac => \key_debounce|ALT_INV_shift\(484),
	datad => \key_debounce|ALT_INV_shift\(4),
	datae => \key_debounce|ALT_INV_shift\(6),
	dataf => \key_debounce|ALT_INV_shift\(486),
	combout => \key_debounce|output_deb~72_combout\);

-- Location: LABCELL_X81_Y17_N42
\key_debounce|output_deb~68\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~68_combout\ = ( \key_debounce|shift\(340) & ( \key_debounce|shift\(334) & ( (\key_debounce|shift\(344) & (\key_debounce|shift\(338) & (\key_debounce|shift\(336) & \key_debounce|shift\(342)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(344),
	datab => \key_debounce|ALT_INV_shift\(338),
	datac => \key_debounce|ALT_INV_shift\(336),
	datad => \key_debounce|ALT_INV_shift\(342),
	datae => \key_debounce|ALT_INV_shift\(340),
	dataf => \key_debounce|ALT_INV_shift\(334),
	combout => \key_debounce|output_deb~68_combout\);

-- Location: LABCELL_X80_Y17_N18
\key_debounce|output_deb~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~69_combout\ = ( \key_debounce|shift\(352) & ( \key_debounce|shift\(406) & ( (\key_debounce|shift\(354) & (\key_debounce|shift\(350) & (\key_debounce|shift\(348) & \key_debounce|shift\(346)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(354),
	datab => \key_debounce|ALT_INV_shift\(350),
	datac => \key_debounce|ALT_INV_shift\(348),
	datad => \key_debounce|ALT_INV_shift\(346),
	datae => \key_debounce|ALT_INV_shift\(352),
	dataf => \key_debounce|ALT_INV_shift\(406),
	combout => \key_debounce|output_deb~69_combout\);

-- Location: LABCELL_X83_Y17_N0
\key_debounce|output_deb~71\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~71_combout\ = ( \key_debounce|shift\(426) & ( \key_debounce|shift\(430) & ( (\key_debounce|shift\(424) & (\key_debounce|shift\(420) & (\key_debounce|shift\(422) & \key_debounce|shift\(428)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(424),
	datab => \key_debounce|ALT_INV_shift\(420),
	datac => \key_debounce|ALT_INV_shift\(422),
	datad => \key_debounce|ALT_INV_shift\(428),
	datae => \key_debounce|ALT_INV_shift\(426),
	dataf => \key_debounce|ALT_INV_shift\(430),
	combout => \key_debounce|output_deb~71_combout\);

-- Location: LABCELL_X85_Y18_N48
\key_debounce|output_deb~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~73_combout\ = ( \key_debounce|shift\(464) & ( \key_debounce|shift\(458) & ( (\key_debounce|shift\(468) & (\key_debounce|shift\(466) & (\key_debounce|shift\(460) & \key_debounce|shift\(462)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(468),
	datab => \key_debounce|ALT_INV_shift\(466),
	datac => \key_debounce|ALT_INV_shift\(460),
	datad => \key_debounce|ALT_INV_shift\(462),
	datae => \key_debounce|ALT_INV_shift\(464),
	dataf => \key_debounce|ALT_INV_shift\(458),
	combout => \key_debounce|output_deb~73_combout\);

-- Location: LABCELL_X83_Y17_N6
\key_debounce|output_deb~74\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~74_combout\ = ( \key_debounce|output_deb~71_combout\ & ( \key_debounce|output_deb~73_combout\ & ( (\key_debounce|output_deb~70_combout\ & (\key_debounce|output_deb~72_combout\ & (\key_debounce|output_deb~68_combout\ & 
-- \key_debounce|output_deb~69_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~70_combout\,
	datab => \key_debounce|ALT_INV_output_deb~72_combout\,
	datac => \key_debounce|ALT_INV_output_deb~68_combout\,
	datad => \key_debounce|ALT_INV_output_deb~69_combout\,
	datae => \key_debounce|ALT_INV_output_deb~71_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~73_combout\,
	combout => \key_debounce|output_deb~74_combout\);

-- Location: LABCELL_X83_Y16_N21
\key_debounce|output_deb~80\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~80_combout\ = ( \key_debounce|shift\(318) & ( (\key_debounce|shift\(316) & (\key_debounce|shift\(314) & (\key_debounce|shift\(312) & \key_debounce|shift\(320)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(316),
	datab => \key_debounce|ALT_INV_shift\(314),
	datac => \key_debounce|ALT_INV_shift\(312),
	datad => \key_debounce|ALT_INV_shift\(320),
	dataf => \key_debounce|ALT_INV_shift\(318),
	combout => \key_debounce|output_deb~80_combout\);

-- Location: LABCELL_X81_Y16_N21
\key_debounce|output_deb~79\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~79_combout\ = ( \key_debounce|shift\(332) & ( (\key_debounce|shift\(324) & (\key_debounce|shift\(330) & (\key_debounce|shift\(326) & \key_debounce|shift\(328)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(324),
	datab => \key_debounce|ALT_INV_shift\(330),
	datac => \key_debounce|ALT_INV_shift\(326),
	datad => \key_debounce|ALT_INV_shift\(328),
	dataf => \key_debounce|ALT_INV_shift\(332),
	combout => \key_debounce|output_deb~79_combout\);

-- Location: MLABCELL_X84_Y13_N51
\key_debounce|output_deb~78\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~78_combout\ = ( \key_debounce|shift\(306) & ( (\key_debounce|shift\(308) & (\key_debounce|shift\(198) & (\key_debounce|shift\(196) & \key_debounce|shift\(200)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(308),
	datab => \key_debounce|ALT_INV_shift\(198),
	datac => \key_debounce|ALT_INV_shift\(196),
	datad => \key_debounce|ALT_INV_shift\(200),
	dataf => \key_debounce|ALT_INV_shift\(306),
	combout => \key_debounce|output_deb~78_combout\);

-- Location: LABCELL_X83_Y14_N0
\key_debounce|output_deb~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~81_combout\ = ( \key_debounce|shift\(310) & ( \key_debounce|shift\(322) & ( (\key_debounce|shift\(194) & (\key_debounce|output_deb~80_combout\ & (\key_debounce|output_deb~79_combout\ & \key_debounce|output_deb~78_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(194),
	datab => \key_debounce|ALT_INV_output_deb~80_combout\,
	datac => \key_debounce|ALT_INV_output_deb~79_combout\,
	datad => \key_debounce|ALT_INV_output_deb~78_combout\,
	datae => \key_debounce|ALT_INV_shift\(310),
	dataf => \key_debounce|ALT_INV_shift\(322),
	combout => \key_debounce|output_deb~81_combout\);

-- Location: MLABCELL_X84_Y14_N12
\key_debounce|output_deb~76\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~76_combout\ = ( \key_debounce|shift\(174) & ( \key_debounce|shift\(178) & ( (\key_debounce|shift\(170) & (\key_debounce|shift\(176) & (\key_debounce|shift\(172) & \key_debounce|shift\(180)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(170),
	datab => \key_debounce|ALT_INV_shift\(176),
	datac => \key_debounce|ALT_INV_shift\(172),
	datad => \key_debounce|ALT_INV_shift\(180),
	datae => \key_debounce|ALT_INV_shift\(174),
	dataf => \key_debounce|ALT_INV_shift\(178),
	combout => \key_debounce|output_deb~76_combout\);

-- Location: LABCELL_X79_Y13_N12
\key_debounce|output_deb~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~66_combout\ = ( \key_debounce|shift\(136) & ( (\key_debounce|shift\(144) & (\key_debounce|shift\(142) & (\key_debounce|shift\(140) & \key_debounce|shift\(138)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(144),
	datab => \key_debounce|ALT_INV_shift\(142),
	datac => \key_debounce|ALT_INV_shift\(140),
	datad => \key_debounce|ALT_INV_shift\(138),
	dataf => \key_debounce|ALT_INV_shift\(136),
	combout => \key_debounce|output_deb~66_combout\);

-- Location: LABCELL_X79_Y10_N18
\key_debounce|output_deb~62\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~62_combout\ = ( \key_debounce|shift\(102) & ( (\key_debounce|shift\(106) & (\key_debounce|shift\(108) & \key_debounce|shift\(104))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(106),
	datab => \key_debounce|ALT_INV_shift\(108),
	datac => \key_debounce|ALT_INV_shift\(104),
	dataf => \key_debounce|ALT_INV_shift\(102),
	combout => \key_debounce|output_deb~62_combout\);

-- Location: LABCELL_X80_Y13_N12
\key_debounce|output_deb~64\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~64_combout\ = ( \key_debounce|shift\(128) & ( \key_debounce|shift\(122) & ( (\key_debounce|shift\(126) & (\key_debounce|shift\(132) & (\key_debounce|shift\(130) & \key_debounce|shift\(124)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(126),
	datab => \key_debounce|ALT_INV_shift\(132),
	datac => \key_debounce|ALT_INV_shift\(130),
	datad => \key_debounce|ALT_INV_shift\(124),
	datae => \key_debounce|ALT_INV_shift\(128),
	dataf => \key_debounce|ALT_INV_shift\(122),
	combout => \key_debounce|output_deb~64_combout\);

-- Location: LABCELL_X80_Y11_N18
\key_debounce|output_deb~63\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~63_combout\ = ( \key_debounce|shift\(120) & ( \key_debounce|shift\(112) & ( (\key_debounce|shift\(114) & (\key_debounce|shift\(116) & (\key_debounce|shift\(118) & \key_debounce|shift\(110)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(114),
	datab => \key_debounce|ALT_INV_shift\(116),
	datac => \key_debounce|ALT_INV_shift\(118),
	datad => \key_debounce|ALT_INV_shift\(110),
	datae => \key_debounce|ALT_INV_shift\(120),
	dataf => \key_debounce|ALT_INV_shift\(112),
	combout => \key_debounce|output_deb~63_combout\);

-- Location: LABCELL_X81_Y13_N42
\key_debounce|output_deb~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~65_combout\ = ( \key_debounce|shift\(154) & ( \key_debounce|shift\(152) & ( (\key_debounce|shift\(146) & (\key_debounce|shift\(156) & (\key_debounce|shift\(148) & \key_debounce|shift\(150)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(146),
	datab => \key_debounce|ALT_INV_shift\(156),
	datac => \key_debounce|ALT_INV_shift\(148),
	datad => \key_debounce|ALT_INV_shift\(150),
	datae => \key_debounce|ALT_INV_shift\(154),
	dataf => \key_debounce|ALT_INV_shift\(152),
	combout => \key_debounce|output_deb~65_combout\);

-- Location: LABCELL_X79_Y13_N18
\key_debounce|output_deb~67\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~67_combout\ = ( \key_debounce|output_deb~63_combout\ & ( \key_debounce|output_deb~65_combout\ & ( (\key_debounce|shift\(134) & (\key_debounce|output_deb~66_combout\ & (\key_debounce|output_deb~62_combout\ & 
-- \key_debounce|output_deb~64_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(134),
	datab => \key_debounce|ALT_INV_output_deb~66_combout\,
	datac => \key_debounce|ALT_INV_output_deb~62_combout\,
	datad => \key_debounce|ALT_INV_output_deb~64_combout\,
	datae => \key_debounce|ALT_INV_output_deb~63_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~65_combout\,
	combout => \key_debounce|output_deb~67_combout\);

-- Location: MLABCELL_X87_Y14_N42
\key_debounce|output_deb~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~77_combout\ = ( \key_debounce|shift\(186) & ( \key_debounce|shift\(190) & ( (\key_debounce|shift\(184) & (\key_debounce|shift\(182) & (\key_debounce|shift\(188) & \key_debounce|shift\(192)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(184),
	datab => \key_debounce|ALT_INV_shift\(182),
	datac => \key_debounce|ALT_INV_shift\(188),
	datad => \key_debounce|ALT_INV_shift\(192),
	datae => \key_debounce|ALT_INV_shift\(186),
	dataf => \key_debounce|ALT_INV_shift\(190),
	combout => \key_debounce|output_deb~77_combout\);

-- Location: LABCELL_X83_Y14_N36
\key_debounce|output_deb~82\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~82_combout\ = ( \key_debounce|output_deb~67_combout\ & ( \key_debounce|output_deb~77_combout\ & ( (\key_debounce|output_deb~75_combout\ & (\key_debounce|output_deb~74_combout\ & (\key_debounce|output_deb~81_combout\ & 
-- \key_debounce|output_deb~76_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~75_combout\,
	datab => \key_debounce|ALT_INV_output_deb~74_combout\,
	datac => \key_debounce|ALT_INV_output_deb~81_combout\,
	datad => \key_debounce|ALT_INV_output_deb~76_combout\,
	datae => \key_debounce|ALT_INV_output_deb~67_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~77_combout\,
	combout => \key_debounce|output_deb~82_combout\);

-- Location: MLABCELL_X82_Y12_N12
\key_debounce|output_deb~104\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~104_combout\ = ( \key_debounce|output_deb~61_combout\ & ( \key_debounce|output_deb~82_combout\ & ( (\key_debounce|shift\(0) & (\key_debounce|output_deb~103_combout\ & (\key_debounce|output_deb~83_combout\ & 
-- \key_debounce|output_deb~88_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_shift\(0),
	datab => \key_debounce|ALT_INV_output_deb~103_combout\,
	datac => \key_debounce|ALT_INV_output_deb~83_combout\,
	datad => \key_debounce|ALT_INV_output_deb~88_combout\,
	datae => \key_debounce|ALT_INV_output_deb~61_combout\,
	dataf => \key_debounce|ALT_INV_output_deb~82_combout\,
	combout => \key_debounce|output_deb~104_combout\);

-- Location: MLABCELL_X82_Y12_N30
\key_debounce|output_deb~105\ : cyclonev_lcell_comb
-- Equation(s):
-- \key_debounce|output_deb~105_combout\ = ( \key_debounce|output_deb~q\ & ( \key_debounce|output_deb~104_combout\ & ( (!\key_debounce|is_LOW~61_combout\) # ((!\key_debounce|is_LOW~104_combout\) # (!\key_debounce|is_LOW~20_combout\)) ) ) ) # ( 
-- !\key_debounce|output_deb~q\ & ( \key_debounce|output_deb~104_combout\ & ( (\key_debounce|output_deb~20_combout\ & ((!\key_debounce|is_LOW~61_combout\) # ((!\key_debounce|is_LOW~104_combout\) # (!\key_debounce|is_LOW~20_combout\)))) ) ) ) # ( 
-- \key_debounce|output_deb~q\ & ( !\key_debounce|output_deb~104_combout\ & ( (!\key_debounce|is_LOW~61_combout\) # ((!\key_debounce|is_LOW~104_combout\) # (!\key_debounce|is_LOW~20_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111101000110011001100101111111111111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_is_LOW~61_combout\,
	datab => \key_debounce|ALT_INV_output_deb~20_combout\,
	datac => \key_debounce|ALT_INV_is_LOW~104_combout\,
	datad => \key_debounce|ALT_INV_is_LOW~20_combout\,
	datae => \key_debounce|ALT_INV_output_deb~q\,
	dataf => \key_debounce|ALT_INV_output_deb~104_combout\,
	combout => \key_debounce|output_deb~105_combout\);

-- Location: FF_X82_Y12_N32
\key_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \key_debounce|output_deb~105_combout\,
	asdata => \SW[0]~input_o\,
	sload => \key_debounce|ALT_INV_init_state~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_debounce|output_deb~q\);

-- Location: LABCELL_X83_Y10_N45
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \SW[0]~input_o\ & ( (!\key_debounce|output_deb~q\ & (\key_debounce|init_state~q\ & ((!\SW_state.wait1~q\) # (\SW_state.wait2~q\)))) ) ) # ( !\SW[0]~input_o\ & ( (!\key_debounce|output_deb~q\ & (((!\SW_state.wait1~q\) # 
-- (\SW_state.wait2~q\)))) # (\key_debounce|output_deb~q\ & (!\key_debounce|init_state~q\ & ((!\SW_state.wait1~q\) # (\SW_state.wait2~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000011101110111000001110111000100000001000100010000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~q\,
	datab => \key_debounce|ALT_INV_init_state~q\,
	datac => \ALT_INV_SW_state.wait1~q\,
	datad => \ALT_INV_SW_state.wait2~q\,
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \Selector2~0_combout\);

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

-- Location: FF_X83_Y10_N47
\SW_state.wait2\ : dffeas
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
	q => \SW_state.wait2~q\);

-- Location: LABCELL_X83_Y10_N54
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \SW_state.wait3~q\ & ( !\SW_state.wait4~q\ & ( (!\key_debounce|init_state~q\ & (\SW[0]~input_o\)) # (\key_debounce|init_state~q\ & ((\key_debounce|output_deb~q\))) ) ) ) # ( !\SW_state.wait3~q\ & ( !\SW_state.wait4~q\ & ( 
-- (\SW_state.wait2~q\ & ((!\key_debounce|init_state~q\ & (\SW[0]~input_o\)) # (\key_debounce|init_state~q\ & ((\key_debounce|output_deb~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100000011010101010000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[0]~input_o\,
	datab => \ALT_INV_SW_state.wait2~q\,
	datac => \key_debounce|ALT_INV_output_deb~q\,
	datad => \key_debounce|ALT_INV_init_state~q\,
	datae => \ALT_INV_SW_state.wait3~q\,
	dataf => \ALT_INV_SW_state.wait4~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X83_Y10_N56
\SW_state.wait3\ : dffeas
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
	q => \SW_state.wait3~q\);

-- Location: LABCELL_X83_Y10_N42
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \SW[0]~input_o\ & ( (!\key_debounce|output_deb~q\ & (\key_debounce|init_state~q\ & ((\SW_state.wait4~q\) # (\SW_state.wait3~q\)))) ) ) # ( !\SW[0]~input_o\ & ( (!\key_debounce|output_deb~q\ & (((\SW_state.wait4~q\) # 
-- (\SW_state.wait3~q\)))) # (\key_debounce|output_deb~q\ & (!\key_debounce|init_state~q\ & ((\SW_state.wait4~q\) # (\SW_state.wait3~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111011101110000011101110111000000010001000100000001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~q\,
	datab => \key_debounce|ALT_INV_init_state~q\,
	datac => \ALT_INV_SW_state.wait3~q\,
	datad => \ALT_INV_SW_state.wait4~q\,
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \Selector4~0_combout\);

-- Location: FF_X83_Y10_N44
\SW_state.wait4\ : dffeas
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
	q => \SW_state.wait4~q\);

-- Location: LABCELL_X83_Y10_N36
\SW_state.ledon~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_state.ledon~0_combout\ = ( \SW_state.ledon~q\ & ( \SW_state.wait4~q\ ) ) # ( !\SW_state.ledon~q\ & ( \SW_state.wait4~q\ & ( (!\key_debounce|init_state~q\ & (\SW[0]~input_o\)) # (\key_debounce|init_state~q\ & ((\key_debounce|output_deb~q\))) ) ) ) # ( 
-- \SW_state.ledon~q\ & ( !\SW_state.wait4~q\ & ( !\SW_state.wait2~q\ $ (((!\key_debounce|init_state~q\ & (!\SW[0]~input_o\)) # (\key_debounce|init_state~q\ & ((!\key_debounce|output_deb~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100011110001010101000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[0]~input_o\,
	datab => \ALT_INV_SW_state.wait2~q\,
	datac => \key_debounce|ALT_INV_output_deb~q\,
	datad => \key_debounce|ALT_INV_init_state~q\,
	datae => \ALT_INV_SW_state.ledon~q\,
	dataf => \ALT_INV_SW_state.wait4~q\,
	combout => \SW_state.ledon~0_combout\);

-- Location: FF_X83_Y10_N38
\SW_state.ledon\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SW_state.ledon~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_state.ledon~q\);

-- Location: LABCELL_X83_Y10_N30
\SW_state.wait1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_state.wait1~0_combout\ = ( \SW_state.ledon~q\ & ( (\SW_state.wait1~q\ & ((!\key_debounce|init_state~q\ & ((\SW[0]~input_o\))) # (\key_debounce|init_state~q\ & (\key_debounce|output_deb~q\)))) ) ) # ( !\SW_state.ledon~q\ & ( 
-- ((!\key_debounce|init_state~q\ & ((!\SW[0]~input_o\))) # (\key_debounce|init_state~q\ & (!\key_debounce|output_deb~q\))) # (\SW_state.wait1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110001011111111111000101111111100000000000111010000000000011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \key_debounce|ALT_INV_output_deb~q\,
	datab => \key_debounce|ALT_INV_init_state~q\,
	datac => \ALT_INV_SW[0]~input_o\,
	datad => \ALT_INV_SW_state.wait1~q\,
	dataf => \ALT_INV_SW_state.ledon~q\,
	combout => \SW_state.wait1~0_combout\);

-- Location: FF_X83_Y10_N32
\SW_state.wait1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SW_state.wait1~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_state.wait1~q\);

-- Location: LABCELL_X83_Y10_N33
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \SW_state.ledon~q\ ) # ( !\SW_state.ledon~q\ & ( (\SW_state.wait1~q\ & \LED[0]~reg0_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW_state.wait1~q\,
	datad => \ALT_INV_LED[0]~reg0_q\,
	dataf => \ALT_INV_SW_state.ledon~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X83_Y10_N34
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

-- Location: LABCELL_X7_Y42_N0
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


