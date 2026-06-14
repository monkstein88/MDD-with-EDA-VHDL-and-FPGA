-- TEXT VIDEO
--
-- This chapter introduces the design of a video interface with hardware bitmap fonts. Instead of dealing with one pixel on screen at a time, we will be dealing with predefined 
-- characters, symbols, sprites or objects. The primary application is of course for the text video. In typical software methods, fonts are stored in files and are constructed 
-- onto screen one pixel at a time when when displaying a character. Many embedded systems were designed with direct hardware support similar to the method to be presented here. 
-- The idea is to have the bitmap fonts stored in a ROM. We may also refer to it as a lookup table or a font table. The ROM holding the bitmap fonts is embedded in the video 
-- interface circuit such that the hardware will provide the appropriate pixel RGB signals at the correct time. The disadvantage of this hardware technique is that the 
-- selection of fonts is often limited. In fact, the design examples in this chapter will have only one set of fonts.
--
-- 7.1. VGA Interface with Hardware Font Table
--
-- 7.1.1. HARDWARE ORGANIZATION
--
-- The functional block diagram shown below gives the video interface circuit with a font table. At the first glance, this design is essentially an extension of previous figures
-- from Chapter 6 (VRAM) with the font table ROM (VROM) added. However, the major difference here is that the Video RAM is not storing color information but the 7-bit ASCII codes. 
-- Each ASCII code corresponds to a pre-stored font in the font table. A total of 128 character fonts are supported.
--
--
--                             +-----------------------------------------------------------------------------------------------------------------------------> VGA_PCLK
--                             |                                                                             
--                             |     (TIMING_CIRCUIT_proc)                         +----+                       +----+                   +----+
--             (vga_pll.qip)   |       +------------+  hs1                         | /\ |    hs2                | /\ |  hs3              | /\ |           
--                 +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|------------------>|/__\|--------------> VGA_HS       
--  CLOCK >-*----->|      |    |pclock |            |                              +----+                       +----+                   +----+
--          |      | PLL  |----*------>|   Timing   |                              +----+                       +----+                   +----+
--  RESET >-+--*-->|      |    |       |  Circuit   |  vs1                         | /\ |    vs2                | /\ |  vs3              | /\ |
--          |  |   +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|------------------>|/__\|--------------> VGA_VS
--          |  |               |       |            |                              +----+                       +----+                   +----+
--          |  +---------------+------>|            |                              +----+                       +----+                 
--          |                  |       |            |  b1                          | /\ |    b2                 | /\ |
--          |                  |       |            |----------------------------->|/__\|---------------------->|/__\|---------------------------------------> VGA_BLANK
--          |                  |       |            |                              +----+                       +----+
--  		|                  |       |            |                                      +----+ FX1           +----+                3
--  		|                  |       |            | X   10          X(2:0)   3           | /\ |-------/------>| /\ |----------------/----------------+
--  		|                  |       |      hcount|------/------*------------/---------->|/__\|       3       |/__\| FX2                             |
--  		|                  |       |            |             |                        +----+               +----+                                 |
--  		|                  |       |            | Y    9      |   Y(2:0)   3           +----+                              +-----------+           |
--  		|                  |       |      vcount|------/--*---+------------/---------->| /\ |------------+                 |           |           |
--  		|                  |       |            |         |   |                        |/__\|            | FY              |    Font   |           |
--  		|                  |       +------------+   +-----+---+                        +----+            |                 |   Table   |        |\ | 
--  		|                  |                        |     |                                              |      pclock     |           |        | \v 
--          |                  +------------------------+-----+----------------------------------------------+---------------->|clock      |        |  \            
--          |                  |                        |     | Y(8:3)                                       |                 |           | font   | M |          
--          |                  |                        |     /6                   +---------------------+   |                 |           |---/--->| U |------> VGA_R, VGA_G, VGA_B
--          |                  |                 X(9:3) |     |                    |      Video RAM      |   |  3              |           |   8    | X |
--          |                  |                       7/     +------->|    13     |                     |   +--/---->|  10    |           |        |  /
--          |                  |                        |              |-----/---->| address_a           |            |---/--->|address    |        | /
--          |                  |                        +------------->|           |                     |     char   |        |           |        |/
--          |                  |                                           "-"---->| data_a          q_a |------/---->|        |           |
--          |                  |                                           '0'---->| wren_a              |      7              +-----------+
--          +------+           +-------------------------------------------------->| clock_a             |                     (vga_vrom.qip)
--                 |                   13                                          |                     |          
-- MEM_ADDR >------+-------------------/------------------------------------------>| address_b           |          
--                 |                                                               |                     |
--   MEM_IN >------+-------------------/------------------------------------------>| data_b          q_b |---+
--                 |                   7                                           |                     |   |
--   MEM_WR >------+-------------------------------------------------------------->| wren_b              |   |
--                 |                                                               |                     |   |
--                 +-------------------------------------------------------------->| clock_b             |   |
--                                                                                 +---------------------+   |          
--                                                                                     (vga_vram.qip)        |
--                                     7                                                                     |
--   MEM_OUT <-------------------------/---------------------------------------------------------------------+
--                                                                      
--                                   Functional block diagram of the VGA interface ("VGA_font.vhd") with a built-in bitmap font table
--
--
--                    TX=0                   TX=1                      TX=2                 TX=3
--         X= 0  1  2  3  4  5  6  7  8  9  A  B  C  D  E  F 10 12 13 14 15 16 17 18 19 1A 1B 1C 1D 1E 1F 20
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--       Y=0|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         1|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         2|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--  TY=0   3|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         4|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         6|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         7|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+
--         8|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         9|  |  |  |  |  |  |  |  I  |  |  | X| X|  |  |  I  | X| X| X| X|  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         A|  |  |  |  |  |  |  |  I  |  | X|  |  | X|  |  I  | X|  |  |  | X|  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         B|  |  |  |  |  |  |  |  I  | X|  |  |  |  | X|  I  | X| X| X| X|  |  I  |  |  |  |  |  |  |  I  |
--   TY=1   +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         C|  |  |  |  |  |  |  |  I  | X| X| X| X| X| X|  I  | X|  |  |  | X|  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         D|  |  |  |  |  |  |  |  I  | X|  |  |  |  | X|  I  | X|  |  |  | X|  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         E|  |  |  |  |  |  |  |  I  | X|  |  |  |  | X|  I  | X| X| X| X|  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--         F|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+==+
--        10|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--        11|  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--          +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--          |  |  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |  |  |  |  |  |  I  |  |  |  |  |  |  |  I  |
--
--                               Displaying the 8 x 8 character fonts on the VGA screen
--
--
-- The design example shown here works on VGA (640 x 480 @ 60 Hz). The fonts are 8 x 8 bitmap fonts, one for each character. The fixed-size bitmap fonts are hardwired so it will 
-- always start at a location whose coordinate "X" and "Y" are both divisible by 8. The figure above, shows the letter 'A' and 'B' on the screen. Character "B" is located at 
-- "TX" = 2 and "TY" = 1, where "TX" and "TY" are the screen coordinate for the text. As shown in the figure, letter "B" is constructed from 64 pixels aranged in eight rows ("Y"= 
-- x"8" to x"F"); each row with eight pixels ("X" = x"10" to x"17"). Mathematically, TX = X/8 and TY = Y/8.  In digital designs, X is a 10-bit number for its range of 0 to 
-- 639 and Y is a 9-bit number for up to 479; then TX = X(9 downto 3) and TY = Y(8 downto 3). In the first figure, "address_a" of the Video RAM is a 13-bit address formed by: 
--
--   Y(8 downto 3) & X(9 downto 3);
--
-- The last three bits of "Y" represents the row number of a character as shown in the second figure above. After one cycle delay, we call these three bits: "FY" in the first figure.
-- As explained in Chapter 6, this one cycle delay is to syncrhonize "FY" with "char" because the Video RAM is a "RAM: 2-PORT" with mandatory input registers but no output register.
-- Video RAM's data output "char" are 7-bit ASCII codes. Due to the arrangement of pixel data in the font table, the memory address to the font table is formed by:
--
--   char & FY; 
-- 
-- The last three bits of "X" represent the location of individual pixel in each row of the font, as shown in the second figure. After two cycles of delays, we call these three bits:
-- "FX2". From the first figure, we see that "FX1" is syncrhonized with "char" and "FY". The font table will bring another one cycle delay before it produces its 8-bit output "font".
-- "FX2" will synchronize with "font". The multiplexer is 8-to-1 multiplexer to output "Font" one bit at a time according to "FX2". Remember that "FX2" is a 2-cycle delayed version of 
-- "X(2 downto 0)". This is consistent with that shown in second figure. The numbering scheme of "X" is from left to right,this is in reverse of what we usually number the bits in a 
-- "std_logic_vector". Therefore, "font" is defined as "std_logic_vector(0 to 7)", so the following VHDL description accurately describes the 8-to-1 multiplexer. 
--
--   VGA_R <= (others => font(to_integer(unsigned(FX2))));
--
-- Finally, the synchronization signals: "VGA_HS" and "VGA_VS" are delayed for three cycles and "blank" is delayed for two cycles, because this design has one more layer of memory 
-- compared to that in the last chapter (Chapter 6).
--
-- 7.1.2 BITMAP FONT CONSTRUCTION
--
-- The table below shows the 128 characters pre-defined in the font table. The first columnf of 32 codes in the original ASCII was dedicated to contorls not characters, as we will see 
-- later. Therefore, we use them to define some Greek letters and special icons. As digital system designers, we have the freedom to slightly modify the meaning of even the standard codes 
-- as long as the modifications did not intrude unpon the standard. 
--
--    Hex    Char   Hex     Char     Hex       Char    Hex       Char
--    0x00    α     0x20   (space)   0x40      @       0x60      ` 
--    0x01    β     0x21    !        0x41      A       0x61      a 
--    0x02    γ     0x22    "        0x42      B       0x62      b 
--    0x03    δ     0x23    #        0x43      C       0x63      c 
--    0x04    ε     0x24    $        0x44      D       0x64      d 
--    0x05    ζ     0x25    %        0x45      E       0x65      e 
--    0x06    η     0x26    &        0x46      F       0x66      f 
--    0x07    θ     0x27    '        0x47      G       0x67      g 
--    0x08    ι     0x28    (        0x48      H       0x68      h 
--    0x09    κ     0x29    )        0x49      I       0x69      i 
--    0x0A    λ     0x2A    *        0x4A      J       0x6A      j 
--    0x0B    μ     0x2B    +        0x4B      K       0x6B      k 
--    0x0C    ν     0x2C    ,        0x4C      L       0x6C      l 
--    0x0D    ξ     0x2D    -        0x4D      M       0x6D      m 
--    0x0E    ο     0x2E    .        0x4E      N       0x6E      n 
--    0x0F    π     0x2F    /        0x4F      O       0x6F      o 
--    0x10    ρ     0x30    0        0x50      P       0x70      p 
--    0x11    σ     0x31    1        0x51      Q       0x71      q 
--    0x12    τ     0x32    2        0x52      R       0x72      r 
--    0x13    υ     0x33    3        0x53      S       0x73      s 
--    0x14    φ     0x34    4        0x54      T       0x74      t 
--    0x15    χ     0x35    5        0x55      U       0x75      u 
--    0x16    ψ     0x36    6        0x56      V       0x76      v 
--    0x17    ω     0x37    7        0x57      W       0x77      w 
--    0x18    ○     0x38    8        0x58      X       0x78      x 
--    0x19    ♥     0x39    9        0x59      Y       0x79      y 
--    0x1A    ☺     0x3A    :        0x5A      Z       0x7A      z 
--    0x1B    ☹    0x3B	;        0x5B      [       0x7B      { 
--    0x1C    ↓     0x3C    <        0x5C      \       0x7C      | 
--    0x1D    ↑     0x3D    =        0x5D      ]       0x7D      } 
--    0x1E    →     0x3E    >        0x5E      ^       0x7E      ~ 
--    0x1F    ←     0x3F    ?        0x5F      _       0x7F      █  
--       Table: The contents of "ascii_char_rom.mif", it adheres mostly to the ASCII code standard.
--
-- We saw the bitmap examples of charcters: "A" and "B" in the second figure above. Each 8 x 8 font is stored in the font table ROM as eight words and each word is 8-bit wide. Therefore, for 
-- characters "A", the first word is "00000000", followed by "00011000". In this design, one pixel is represented by one bit and hence monochrome or single color. The ASCII code for "A" is 
-- x"41" or "1000001". The first row of "A" can be found in the font table at address "1000001000", where the first seven bits of the memory address is the ASCII code for "A" and the last three
-- bits "000" means the first row of the font. Obviously, the second row of "A" is at font table address: "1000001001" and so on. To make the address more readable, we may express the address 
-- in Octal such that thefirst row of "A" is in adress O"1010", second row is in address O"1011", ..., and the last row is in address O"1017". The memory initialization file: "ascii_char_rom.mif" 
-- looks like:
--
--  WIDTH=8;
--  DEPTH=1024;
--  ADDRESS_RADIX=OCT;
--  DATA_RADIX=BIN;
--
--  CONTENT BEGIN
--  ...
--
--                   %%%%%%%%%%
--  1010: 00000000 ; %        %
--  1011: 00011000 ; %   **   %
--  1012: 00100100 ; %  *  *  %
--  1013: 01000010 ; % *    * %
--  1014: 01111110 ; % ****** %
--  1015: 01000010 ; % *    * %
--  1016: 01000010 ; % *    * %
--  1017: 00000000 ; %        %
--                   %%%%%%%%%%
--                   %%%%%%%%%%
--  1010: 00000000 ; %        %
--  1011: 01111100 ; % *****  %
--  1012: 01000010 ; % *    * %
--  1013: 01111100 ; % *****  %
--  1014: 01000010 ; % *    * %
--  1015: 01000010 ; % *    * %
--  1016: 01111100 ; % *****  %
--  1017: 00000000 ; %        %
--                   %%%%%%%%%%
--
--
-- 7.1.3. ROM: 1-PORT 
--
-- The font table is realized using a ROM. Since we cannot write to a ROM once the circuit is programmed onto the FPGA, we must have a way to give the ROM its contents. We use the "Memory Compiler" 
-- under the "MegaWizard Plug-In Manager" as before, but this time, to generate a "ROM: 1-Port". First, we are storing 128 fonts for the 7-bit ASCII code and each font will take up eight addresses. 
-- The ROM must have 128 x 8 = 1204 memory locations or words. This is consistent with the 10-bit memory address shown in the first figure above. The data width of this ROM is eight since we have 
-- eight pixel per row and one bit per pixel. Opening up the "Memory Compiler" for "ROM: 1-PORT" , in the menus we have to include the file name "ascii_char_rom.mif" as the memory initialization 
-- file. We also checked "Allow In-System Memory Content Editor to ..." and choose the instance ID as "FONT". This function will allow designers to modify the ROM content using the "In-System Memory 
-- Content Editor" tool after the FPGA has been programmed with the design. We will introduce this tool later. 
--
-- The schematic of the ROM on the left hand side of the "ROM: 1-Port" in the  "MegaWizard Plug-In Manager" window  shows that the ROM has been created without a registerd output. This is curcial in 
-- identifying the appropriate number of cycles to delay for the synchronizatioon of signals. The design in the first figure above assumes thath both the Video RAM (vram) and the font table ROM (vrom) 
-- are constructed without registered outputs.
--
-- 7.1.4. DESIGN OF VGA INTERFACE WITH BUILT-IN FONT TABLE 
-- 
-- The VHDL file "VGA_FONT.vhd" is shown below. The major difference between this and the "VGA_MEM.vhd" is the inclusion of the font table. The description is quite straightforward and can be easily
-- followed from the first figure above.
--
-- ...
-- ...
-- ...
-- 
-- 7.1.5. TEXT VIDEO SCREEN TEST 
--
-- We will now construct a text video screen test circuit as in the below figure to verify the working of the VGA interface with font table presented in the last section. The VGA screen will display 
-- 80 x 60 characters, and so we need a 7-bit "X" for a range of 0 to 79 and a 6-bit "Y" for 0 to 59. The Video RAM (VRAM) size is 8192 x 7. The idea for the screen test is to fill up the entire 
-- screen with characters and to show all 128 fonts in the table. The operations of the FSM "screen_test" may be described in a high-level pseudo-code as follows:
--
--   Data = 0;
--   For(y = 0 to 59) 
--      VRAM(y*128 + x) = data;
--       Data = data + 1;
--
-- "Data" is a 7-bit unsigned number and its range is from 0 to 127. When we write "data" to the Video RAM, the VGA interface will treat it as an ASCII code and display the appropriate bitmap font on 
-- the video screen. The first row will show the fonts with ASCII codes 0 to 79. The second row will begin with ASCII cod 80 or x"50", or character "P". When "Data" reaches 127 it will start from 0 
-- again and so we will see the fonts for ASCII codes 0 to 31 in the last part of the second row. The third row will begin with ASCII code 32 or x"20" , or space, and so on.
--
--                                                             
--                                                              +----------------------+ 
--                +-------------------------------------------->|   VGA interface      |----------------> VGA_PCLK
--                |                                             |   with Video RAM     |----------------> VGA_HS
--                |  +----------------------------------------->|        and           |----------------> VGA_VS 
--                |  |   +---------------+                      |     Font Table       |----------------> VGA_BLANK_N
--    CLOCK_50M >-*--+-->| FSM           |   7                  |                      |     8
--                   |   | screen_test  X|---/-->|     mem_addr |                      |-----/----------> VGA_R
--    RESET_N   >----*-->|               |   6   |--------/---->|                      |     8
--                       |              Y|---/-->|       13     |                      |-----/----------> VGA_G
--                       |               |          7    mem_in |                      |     8
--                       |         mem_in|----------/---------->|                      |-----/----------> VGA_B
--                       |               |               mem_wr |                      |     7
--                       |         mem_wr|--------------------->|                      |-----/----------> MEM_OUT
--                       +---------------+                      +----------------------+ 
--                         
--     Functional Block Diagram of the Text Video screen test circuit showing connections to the VGA itnerface with font table.                                        
-- 
--
-- 7.1.6. IN-SYSTEM MEMORY CONTENT EDITOR 
-- 
-- Altera's Quartus II provides an "In-System Memory Content Editor" to read, write, or monitor the contents of the built-in memory during runtime. As depicted when declaring and configuring 
-- the 1-PORT ROM in the MegaWizard, the font table ROM has run-time instance ID called "FONT" (VROM). First, the FPGA is programmed with the configuration of the text video screen test circuit. 
-- As long as the USB-Blaster cable is still connected, and the "In-System Memory Content Editor" window is open, information can be retrieved from the FPGA contiously; and thus monitoring the 
-- memory content in real time. Users may also change the memory contents right on the screen and then write them to the ROMs inside FGPAs. This gives the ability to instantly try out the new  
-- contents on the design. However, one should remember thtat such changes are not permanent as they occur only on the hardware currently on the FPGA. The font for character "A" is stored at 
-- addresses: O"1010" to O"1017" as shown earlier. However, the memory content editor uses hexadecimal and so the addresses are : "1000001000" = x"208" to "1000001111" = x"20F". The font is 
-- highlighted (in the Editor window in Quartus), the eight words for "A" are: x"00" ,x"18", x"24", "42" , x"7E", x"42", x"42", x"42", and x"00".
--
-- 
-- 7.2. Text Terminal Design Example
--
-- The simple text terminal to be demonstrated here will put the printable keyboard inputs on the VGA text video screen. The first problem is that the PS/2 keyboard, as we have seen in Chapter 5, 
-- uses its own scan codes (the make and the break codes). However, the font table above uses the ASCII code. This is because the ASCII code is still the standard encoding method for characters. 
-- The original ASCII code has 7 bits (such that an 8-bit or one byte of data can hold one ASCII character with a parity bit), as shown in the ASCII table below. Since ASCII was invented at the 
-- age of TTY and electronic typewriters, there are 32 control sequences (x"00" to x"1F") to control the "carriage" movement, paper movement and even ringing a bell. Some of these controls are 
-- still in use today, such as TAB, LF, CR, etc. The differences between the Bitmap Table (above) and the ASCII Table (below), are all from these control sequences.
--
-- 
-- Hex	Character	Description                   Hex	Character	Description          Hex  Character  Description               Hex    Character  Description
-- 00	  NUL	    Null                          20	  (Space)	Space                40	  @	         At Sign                   60	  `	         Grave Accent
-- 01	  SOH	    Start of Heading              21	  !	        Exclamation Mark     41	  A	         Upper Case Letter A       61	  a          Lower Case Letter a
-- 02	  STX	    Start of Text                 22	  "	        Double Quote         42	  B	         Upper Case Letter B       62	  b          Lower Case Letter b
-- 03	  ETX	    End of Text                   23	  #	        Hash or Number       43	  C	         Upper Case Letter C       63	  c          Lower Case Letter c
-- 04	  EOT	    End of Transmission           24	  $	        Dollar Sign          44	  D	         Upper Case Letter D       64	  d          Lower Case Letter d
-- 05	  ENQ	    Enquiry                       25	  %	        Percentage           45	  E	         Upper Case Letter E       65	  e          Lower Case Letter e
-- 06	  ACK	    Acknowledge                   26	  &	        Ampersand            46	  F	         Upper Case Letter F       66	  f          Lower Case Letter f
-- 07	  BEL	    Bell                          27	  '	        Single Quote         47	  G	         Upper Case Letter G       67	  g          Lower Case Letter g
-- 08	  BS	    Backspace                     28	  (	        Left Parenthesis     48	  H	         Upper Case Letter H       68	  h          Lower Case Letter h
-- 09	  HT	    Horizontal Tab                29	  )	        Right Parenthesis    49	  I	         Upper Case Letter I       69	  i          Lower Case Letter i
-- 0A	  LF	    NL Line Feed, New Line        2A	  *	        Asterisk             4A	  J	         Upper Case Letter J       6A	  j          Lower Case Letter j
-- 0B	  VT	    Vertical Tab                  2B	  +	        Plus Sign            4B	  K	         Upper Case Letter K       6B	  k          Lower Case Letter k
-- 0C	  FF	    NP Form Feed, New Page        2C	  ,	        Comma                4C	  L	         Upper Case Letter L       6C	  l          Lower Case Letter l
-- 0D	  CR	    Carriage Return               2D	  -	        Minus Sign           4D	  M	         Upper Case Letter M       6D	  m          Lower Case Letter m
-- 0E	  SO	    Shift Out                     2E	  .	        Period               4E	  N	         Upper Case Letter N       6E	  n          Lower Case Letter n
-- 0F	  SI	    Shift In                      2F	  /	        Slash                4F	  O	         Upper Case Letter O       6F	  o          Lower Case Letter o
-- 10	  DLE	    Data Link Escape              30	  0	        Zero                 50	  P	         Upper Case Letter P       70	  p	         Lower Case Letter p
-- 11	  DC1	    Device Control 1              31	  1	        Number One           51	  Q	         Upper Case Letter Q       71	  q	         Lower Case Letter q
-- 12	  DC2	    Device Control 2              32	  2	        Number Two           52	  R	         Upper Case Letter R       72	  r	         Lower Case Letter r
-- 13	  DC3	    Device Control 3              33	  3	        Number Three         53	  S	         Upper Case Letter S       73	  s	         Lower Case Letter s
-- 14	  DC4	    Device Control 4              34	  4	        Number Four          54	  T	         Upper Case Letter T       74	  t	         Lower Case Letter t
-- 15	  NAK	    Negative Acknowledge          35	  5	        Number Five          55	  U	         Upper Case Letter U       75	  u	         Lower Case Letter u
-- 16	  SYN	    Synchronous Idle              36	  6	        Number Six           56	  V	         Upper Case Letter V       76	  v	         Lower Case Letter v
-- 17	  ETB	    End of Transmission Block     37	  7	        Number Seven         57	  W	         Upper Case Letter W       77	  w	         Lower Case Letter w
-- 18	  CAN	    Cancel                        38	  8	        Number Eight         58	  X	         Upper Case Letter X       78	  x	         Lower Case Letter x
-- 19	  EM	    End of Medium                 39	  9	        Number Nine          59	  Y	         Upper Case Letter Y       79	  y	         Lower Case Letter y
-- 1A	  SUB	    Substitute                    3A	  :	        Colon                5A	  Z	         Upper Case Letter Z       7A	  z	         Lower Case Letter z
-- 1B	  ESC	    Escape                        3B	  ;	        Semicolon            5B	  [	         Left Square Bracket       7B	  {	         Left Curly Bracket
-- 1C	  FS	    File Separator                3C	  <	        Less Than            5C	  \	         Backslash                 7C	  |	         Vertical Bar
-- 1D	  GS	    Group Separator               3D	  =	        Equals Sign          5D	  ]	         Right Square Bracket      7D	  }	         Right Curly Bracket
-- 1E	  RS	    Record Separator              3E	  >	        Greater Than         5E	  ^	         Caret or Circumflex       7E	  ~	         Tilde
-- 1F	  US	    Unit Separator                3F	  ?	        Question Mark        5F	  _	         Underscore                7F	  (DEL)	     Delete
--
--                                                               ASCII TABLE 
--
--
-- 7.2.1. DESIGN OVERVIEW
--
-- The connections of the text terminal FSM to the video interface, as shown in the functional block diagram (below) are identical to previous designs. The PS/2 keyboard is added to the design so 
-- users can have an input device to put characters on the screen. The keyboard will be modified to provide an ASCII code output alongside the scan code output. Since all "printable" characters are 
-- supported by the font table, we may directly write the ASCII codes to the video RAM. However, we, still need to examine scan codes to distinguish the "make" and the "break" codes. As mentioned 
-- earlier in Chapter 5, when the user "types" a character on the keyboard, the key was actually being "pressed" and then "released". The PS/2 keyboard sends the make code when the key is being 
-- pressed and the break code when the key is being released. In the text terminal application, the break codes must be identified and discarded. The procedure or algorithm used in Chapter 5 will 
-- be applied here.
--
--
--                                                              +----------------------+ 
--                +-------------------------------------------->|   VGA interface      |----------------> VGA_PCLK
--                |                                             |   with Video RAM     |----------------> VGA_HS
--                |  +----------------------------------------->|        and           |----------------> VGA_VS 
--                |  |   +---------------+                      |     Font Table       |----------------> VGA_BLANK_N
--    CLOCK_50M >-*--+-->| FSM           |   7                  |                      |     8
--                   |   | Terminal     X|---/-->|     mem_addr |                      |-----/----------> VGA_R
--    RESET_N   >----*-->|               |   6   |--------/---->|                      |     8
--                       |              Y|---/-->|       13     |                      |-----/----------> VGA_G
--                       |               |          7    mem_in |                      |     8
--                       |         mem_in|----------/---------->|                      |-----/----------> VGA_B
--                       |               |               mem_wr |                      |     7
--                       |         mem_wr|--------------------->|    (VGA_font.vhd)    |-----/----------> MEM_OUT
--                       +---------------+                      +----------------------+ 
--                         ^   |   ^   ^
--                         |   |   |   +---------------------+
--                         |   |   +---------------------+   |
--                         |   +----------------------+  |   |
--                         +----------------------+   |  |   |
--                       +----------------+       |   |  |   |
--                       | Keyboard       | ready |   |  |   |
--                       | Interface      |-------+   |  |   |
--                       | with ASCII     | ack       |  |   |
--                       |                |<----------+  |   |
--                       |                | scan_code  8 |   |
--    PS2_CLK   >--------|                |------------/-+   |
--                       |                | ascii            |
--    PS2_DATA  >--------| (keyboard.vhd) |------------/-----+
--                       +----------------+            8
--                         
--                                    Functional Block Diagram of the Text Terminal Example Circuit
-- 
-- The FSM "Terminal" will be responsible for the main text terminal functions. This design will simply allow users to type characters on the PS/2 keyboard and dipslay those characters on the screen. 
-- Nevertheless, we still need to take care of line wrap and screen scrolling for the operation to work correctly. Also, a cursor is shown to give users a visual clue as to where the next character will 
-- show up on the screen. The ASCII code x"7F" has been designated to a bitmap font of a solid block. We will use this as the screen cursor. Moving the cursor is similar to the animation of an object 
-- on screen: erase it from the current location by writing a space, update the location and then print it in the new location. Of course, the ASCII code of the new character is written to the cursor's 
-- old position.
--
-- The ASCII table (above), shows the original meanings of the ASCII codes, i.e. CR = x"OD". However, according in ASCII VROM table ("ascii_char_rom.mif"), if we write x"OD" to the VRAM, a Greek letter 
-- 'ξ' is displayed on screen. This discrepancy will be taken care of by the FSM "Terminal". When the "Enter" key is hit, we will receive a scan code x"5A" and an ASCII code x"0D" from the keyboard 
-- interface. However, we must detect this either using the scan code or the ASCII code and not write x"0D" to the Video RAM. Therefore, when we press the "Enter" key, the Greek letter 'ξ' is not shown
-- on scree. Instead, the FSM "Terminal" will move the cursor to the beginning of the next line. The "Enter" key is treated as a command key not a printable character input key. Because of this, the 
-- Greek letters and special characters in the ASCII VROM ("ascii_char_rom.mif") table (above) will not be seen in this design.
--
-- 
-- 7.2.2. CONVERTING SCAN CODES TO ASCII CODES 
--
-- The scan code assignments were shown in Chapter 5 in the "Scan code assignments of a typical PS2/2 keyboard" figure. Examining the assignments carefully will reveal that most of the scan codes are 
-- less than x"7F" and therefore need only 7-bit. The exceptions are x"F0" for the break codes, x"E0" for the multi-byte scan codes, x"E1" for the "Pause/Break" key, and x"83" for the "F7" function key.
-- These exceptions will be ingored for now. The scan code to ASCII code conversion here will use only the last seven bits of the scan codes and convert them to the corresponding 7-bit ASCII codes. As 
-- explained in Chapter 5, the PS/2 keyboard did not support the "Shift" and the "Ctrl" keys directly. In this design example, we also will not support these functions. Instead we will convert the scan 
-- code to the ASCII codes for upper case letters 'A' to 'Z', and for numbers '0' to '9', etc. The Figure below shows the contents of the scan code to ASCII lookup table ROM. The "A" key has a scan code: 
-- x"1C". The last seven bits of this scan code are used as the address and so the entry is at the second row marked "10" and under the column marked "+c". The data in this location is x"41" or the ASCII 
-- code for "A". We may change this to x"61" for "a", as this is an arbitrary decision. The ROM can be created using the "Memory Compiler" as an "ROM: 1-Port" similar to the font table's case. The 
-- initialization file is the "scan_to_ascii.mif" as shown in the below figure, and the instance ID is "KEY".
-- 
--                                     scan_to_ascii.mif
--                    Addr +0 +1 +2 +3 +4 +5 +6 +7 +8 +9 +a +b +c +d +e +f
--                    ----+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      00|20|20|20|20|20|20|20|20|20|20|20|20|20|09|60|20|
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      10|20|20|20|20|20|51|31|20|20|20|5A|53|41|57|32|20| 
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      20|20|43|58|44|45|..|..|..|  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      30|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      40|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      50|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      60|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                      70|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--                        +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+
--                     
--       The contents (excerpt) of "scan_to_ascii.mif" as seen fron the mif editor of Quartus II
--        
-- The following VHDL code is added to the keyboard.vhd to instantiate the ROM component that converts scan codes to ASCII codes. The scan codes have eight bits but only the lower seven bits are used as 
-- the address to this lookup table ROM. The output 'q' is also seven bits, but since "ascii_code" is also eight bits, a '0' is appended in the MSB of the seven bit "ascii". Because of the mandatory input 
-- registers, "ascii" or "ascii_code". 
--
--   Scan_code_to_ASCII: entity work.krom 
--   port map(
--      clock => clock,
--      address => scan_code(6 downto 0),
--      q => ascii
--   );
--   ascii_code <= '0' & ascii;
--
--
-- 7.2.3. FMS DESIGN
--
-- The "macro" view flowchart of the FSM "Terminal" is as explained. The handshaking with the keyboard interface is exactly like we have seen in Chapter 5. In this design, we need to ignore x"E0" and x"F0",
-- as well as the break codes. When a make code is detected, we will then proceeed to check if this is an ASCII code for CR. The CR function is carried out by first erase the cursor, and then forcing "XT"=0 
-- and increment "YT" by one. "XT" and "YT" indicate the screen position of the next cursos. This will move the cursor to the begiinning of the next line. Of course , we need to check whether we have reached 
-- the end of the scree or "YT > 59" after it is incremented by one. If so, we will have to scroll the screen up by one line.
--
-- Actually, as will be explained below, we will also detect Backspace, Tab and Esc. However, these three cases will only be detected and no action will be taken. If the ASCII code is not one of the four 
-- control sequences: CR, Backspsace, Tab and Esc, it will print it on screen. The new character will directly replace he current cursor. "XT" is then incremented by one to effectively "move" cursor to right.
-- If "XT > 79" after it is incremented by one, we have reached the end of the line. In this case, we will implement a line wrap such that "XT" is forced to 0 and "YT" is incremented by one. By doing so, we 
-- may reach the end of screen, and so we will check if "YT > 59" as before and perform the screen scroll if necessary.
--
-- In Chapter 5, we learned that the PS/2 keyboard sends scan codes when the key is pressed (make codes) and when the key is released (break codes). Also, some scan codes are actually sequence of two bytes; 
-- whose first byte is always x"E0". For example, when key "A" is pressed, the scan code received is x"1C"; when this key is released, PS/2 keyboard will send x"F0" followed by x"1C". If the left arrow key 
-- is pressed, the scan code is x"E0" followed by x"6B"; when the left arrow key is released, the scan codde is x"E0" followed by x"F0" followed by x"6B". From the table (above), we see that x"1C" is 
-- converted to x"41', the ASCII code for "A". The second byte of the scan code for the left arrow key is x"6B". This code will be converted to x"34", or ASCII code for x"4". To make all these work correctly,
-- we need to ignore the break code and x"E0" as we have seen in Chapter 5. In this section, we demonstrate the use of a FIFO for this purpose.
--
-- The strategy here is to use a 2-byte FIFO, "code_buf", to hold the previous and the current scan codes. In other words, "code_buf" is holding a two-byte sequence of scan codes. "Code_buf(15 downto 8)" is 
-- the older byte and "code_buf(7 downto 0)" is the new byte. When we see x"E0" and x"F0" as the new byte, they are not printed on screen. Also, when we see x"F0" as the old byte, the new byte is ignored 
-- and will not be printed on screen. Next, we examine the ASCII code to identify the four ASCII control sequences: CR, BS, TAB and ESC. Note that these four ASCII codes will be displayed as Greek letters if 
-- we write them to the Video RAM. In this example design, we will implement only the CR function. All other three ASCII codes will be detected but will provide no action. The VHDL description of this is 
-- shown below:
--
-- ... 
--    WHEN shift_code =>
--       code_buf <= code_buf(7 downto 0) & scan_code;
--       SV <= new_key;
--    WHEN new_key => 
--       ack <= '1';
--       if(code_buf(15 downto 8)/= X"F0" and -- check if, this is a "break code" in a passed instance)
--          code_buf( 7 downto 0)/= X"E0" and -- check if, this is a 1st byte of a multy-byte "scan code"
--          code_buf( 7 downto 0)/= X"F0") then -- check if, this is a "break codes" in a current instance)                  
--          SV < new0; -- if not, then this is a "make code".
--       else
--          SV <= wait_for_KB_ready;  
--       end if;
-- -----------------------------------------------
--    WHEN new0 =>
--       if(ascii=X"0D") then -- Take different action if CR
--          SV <= cr0;
--       elsif(ascii=X"08") then -- Backspace 
--          SV <= BS;
--       elsif(ascii=x"09") then -- TAB 
--          SV <= TAB;
--       elsif(ascii=x"1B") then -- ESC 
--          SV <= ESC;
--       else 
--          SV <= new1;
--       end if;
--    ......
--    
--    WHEN BS | TAB | ESC => 
--       SV <= wait_for_KB_ready;  
--
-- ...
-- 
-- Carriage return is a legacy term from the old typewriter days. It means that the next character type in should appear as the first character on the next line. Effectively, we need to move 
-- cursor directly to the beginning of the next line; regardless of the current cursor position. This happens when the "Enter" key, ASCII x"0D", is pressed. First, we follow the same procedure 
-- of a write operation to the video RAM by taking extra state idling to write an ASCII space, x"20", to the current cursor position. We then force "XT" to 0 and increment "YT" by one.
--
-- .....
--    WHEN cr0 => 
--       x <= xt;
--       y <= yt; 
--       mem_wr <= '1';
--       mem_in <= space;  -- space to erase old cursor 
--       SV <= cr1;
--    WHEN cr1 =>  -- idle for one state, because VRAM writing
--       SV <= cr2; 
--    WHEN cr2 => 
--       mem_wr <= '0'; -- disable writing to VRAM
--       xt <= to_unsigned(0,7); 
--       yt <= yt+1;
--       SV <= new5;
-- .....
--
--
-- When the end of the screen is reached, the entire screen is scrolled up by one line. This will leave the last line on screen free for the subsequent inputs. Specifically, scrolling the screen may 
-- be realized by copying the line below to the line above; and then erase the last line. We may use high-level pseudo-codes below to describe this action. The copying starts from the second line 
-- and the original first line will be discarded.
--
-- For (y=1 to screen_height-1) 
--      For(x=0 to screen_width-1) 
--          VRAM(x, y-1) <= VRAM(x,y);
-- Clear last line;
--
--
-- 7.2.4 VHDL CODES 
--
-- The VHDL code of the top-level text terminal circuit is shown below.
--
-- ........
--
-- 7.3.1 COLORED TEXT 
--
-- In the "Text_Terminal" example, character fonts are monocrhome; meaning single color. Essentially, each pixel in the bitmap pattern has only one bit for color. We may consider this 
-- one bit as an on/off signal to turn on the desired pixels that form the pattern. Even though each character can have only one color, a simple addition can make each character on screen
-- has its own color. The Figure below shows the functional block diagram of "VGA_color.vhd" that allow each character to be displayed in any one of the eight possible colors. The three bits 
-- for color are associated with the ASCII code stored in the Video RAM, not with the font table. 
--
--
--                             +-----------------------------------------------------------------------------------------------------------------------------> VGA_PCLK
--                             |                                                                             
--                             |     (TIMING_CIRCUIT_proc)                         +----+                       +----+                   +----+
--             (vga_pll.qip)   |       +------------+  hs1                         | /\ |    hs2                | /\ |  hs3              | /\ |           
--                 +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|------------------>|/__\|--------------> VGA_HS       
--  CLOCK >-*----->|      |    |pclock |            |                              +----+                       +----+                   +----+
--          |      | PLL  |----*------>|   Timing   |                              +----+                       +----+                   +----+
--  RESET >-+--*-->|      |    |       |  Circuit   |  vs1                         | /\ |    vs2                | /\ |  vs3              | /\ |
--          |  |   +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|------------------>|/__\|--------------> VGA_VS
--          |  |               |       |            |                              +----+                       +----+                   +----+
--          |  +---------------+------>|            |                              +----+                       +----+                 
--          |                  |       |            |  b1                          | /\ |    b2                 | /\ |
--          |                  |       |            |----------------------------->|/__\|---------------------->|/__\|---------------------------------------> VGA_BLANK
--          |                  |       |            |                              +----+                       +----+
--  		|                  |       |            |                                      +----+ FX1           +----+                3
--  		|                  |       |            | X   10          X(2:0)   3           | /\ |-------/------>| /\ |----------------/----------------+
--  		|                  |       |      hcount|------/------*------------/---------->|/__\|       3       |/__\| FX2                             |
--  		|                  |       |            |             |                        +----+               +----+                                 |
--  		|                  |       |            | Y    9      |   Y(2:0)   3           +----+                              +-----------+           |
--  		|                  |       |      vcount|------/--*---+------------/---------->| /\ |------------+                 |           |           |
--  		|                  |       |            |         |   |                        |/__\|            | FY              |    Font   |           |
--  		|                  |       +------------+   +-----+---+                        +----+            |                 |   Table   |        |\ | 
--  		|                  |                        |     |                                              |      pclock     |           |        | \v 
--          |                  +------------------------+-----+----------------------------------------------+---------------->|clock      |        |  \            
--          |                  |                        |     | Y(8:3)                                       |                 |           | font   | M |          
--          |                  |                        |     /6                   +---------------------+   |       3         |           |---/--->| U |----+
--          |                  |                 X(9:3) |     |                    |      Video RAM      |   +-------/-->| 10  |           |   8    | X |    |
--          |                  |                       7/     +------->|    13     |                     |     (char6:0) |-/-->|address    |        |  /     |
--          |                  |                        |              |-----/---->| address_a           |        +--/-->|     |           |        | /      |
--          |                  |                        +------------->|           |                     |   char |  7         |           |        |/       |
--          |                  |                                           "-"---->| data_a          q_a |----/---*            |           |                 |
--          |                  |                                           '0'---->| wren_a              |   10   |            +-----------+    +------------+
--          +------+           +-------------------------------------------------->| clock_a             |        |            (vga_vrom.qip)   |
--                 |                   13                                          |                     |        |                             |  +----+
-- MEM_ADDR >------+-------------------/------------------------------------------>| address_b           |        |          +----+             *--|     \
--                 |                                                               |                     |        |  char(9) | /\ |     c(2)    |  | AND  +-------> VGA_R
--   MEM_IN >------+-------------------/------------------------------------------>| data_b          q_b |---+    *----------|/__\|-------------+--|     / 
--                 |                  10                                           |                     |   |    |          +----+             |  +----+
--   MEM_WR >------+-------------------------------------------------------------->| wren_b              |   |    |                             |  +----+
--                 |                                                               |                     |   |    |          +----+             *--|     \
--                 +-------------------------------------------------------------->| clock_b             |   |    |  char(8) | /\ |     c(1)    |  | AND  +-------> VGA_G
--                                                                                 +---------------------+   |    *----------|/__\|-------------+--|     / 
--                                                                                     (vga_vramc.qip)       |    |          +----+             |  +----+
--                                    10                                                                     |    |                             |  +----+
--   MEM_OUT <-------------------------/---------------------------------------------------------------------+    |          +----+             *--|     \
--                                                                                                                |  char(7) | /\ |     c(0)       | AND  +-------> VGA_B
--                                                                                                                *----------|/__\|----------------|     /  
--                                                                                                                           +----+                +----+
--                                                                         Adding 3-bit color to individual  (VGA_color.vhd)         
--
--
-- The video RAM now has 10-bit data: 3-bit, "char(9 downto 7), for color and 7-bit, "char(6 downto 0)", for the ASCII code. The font table and the multiplexer arrangemnt are identical to 
-- that in previous design. However, the multiplexer output will not go directly to VGA_R, VGA_G, VGA_B. Instead it will be AND-ed with the 3-bit color data associated with the current character. 
-- As explained earlier, this one bit multiplexer output is the pixel on/off signal. In the monochrome text video case, we use this signal to force RGB to either all 1's (ON) or all 0's (OFF). 
-- For colored text, turn on a pixel means assign the 3-bit color code to the RGB, while turn off a pixel still mean forcing RGB to all 0's. This wis exactly what the Boolean AND operator will 
-- do. Since we use only three bits for color, one bit is assigned to one prime color output. For the DE1 board, each prime color output has four bits, while DE2-115 and DE1-SoC boards have eight 
-- bits for each prime color output. The array aggregate notation in VHDL can be used here to avoid the mentioning of specific output size. Note that one cycle delay is necessary for the 3-bit 
-- color data, since it has to syncrhonize with the font table outputs. The three AND gates shown in the figure above can be implemented with the "AND" operator in the RGB assignment statements, 
-- such that:
--
--    VGA_R <= (others => c(2) AND font(to_integer(unsigned(FX2))));
--    VGA_G <= (others => c(2) AND font(to_integer(unsigned(FX2))));
--    VGA_B <= (others => c(2) AND font(to_integer(unsigned(FX2))));
--
-- On the host FSM side, when writing a character to the video RAM, the 7-bit ASCII code is appended with a 3-bit color code and placed in "mem_in". Assuming that the 3-bit color data is stored 
-- in a signal called "color", then:
--
--    mem_in <= color & ascii(6 downto 0);
--
-- This design assumes that the 3-bit color is appended to the MSB. Howeverm we may arbitrarily decide to append the 3-bit color to the LSB such that: 
-- 
--    mem_in <= ascii(6 downto 0) & color;
--
-- However, in this case, the design in the above figure, must be modified accordingly. Specifically, the video RAM connections are unchanged except for the arrangement for its 10-bit "char" 
-- output. In this modified design, the seven bits to be used for the font table address are "char(9 downto 3)", and "char(2)" to "c(2)", "char(1)" to "c(1)", and "char(0)" to "c(0)".
-- 
--   .......
--  
-- The screen test circuit shown earlier can be modified to test this colored text video interface design. The data widths for "mem_in" and "mem_out" are increased from seven to ten. A 3-bit 
-- signal called "color" is added to test the colored text design. "Color" is initialized to 1 and will be incremented by one each time but will stay within the range of 1 to 7, since "color" = 0 
-- is not visible anyway (it is just black).
-- 
--   .......
-- 
-- Similarly, the "Text_terminal" design in previous section can be modified accordingly to use the "VGA_color" interface. Assuming that we use "SW(2 downto 0)" to control the color for current 
-- keyboard inputs, the state "new1" is modified as:
--
--   WHEN new1 => 
--      x <= xt; y <= yt; mem_wr <= '1';
--      mem_in <= SW(2 downto 0) & ascii(6 downto 0);
--      SV <= new2;
--
-- By changing the settings of "SW(2 downto 0)", the subsequent character swill be displayed in the selected color. The 3-bit color was part of the 10-bit data stored in the video RAM (VRAMC) for a 
-- character. Therefore changing the settings of "SW(2 downto 0)" will not change the colors on screen since they are already stored in the Video RAM.
--
--
--                                                              +----------------------+ 
--                +-------------------------------------------->|   VGA interface      |----------------> VGA_PCLK
--                |                                             |   with Video RAM     |----------------> VGA_HS
--                |  +----------------------------------------->|        and           |----------------> VGA_VS 
--                |  |   +---------------+                      |     Font Table       |----------------> VGA_BLANK_N
--    CLOCK_50M >-*--+-->| FSM           |   7                  |                      |     8
--                   |   | Terminal     X|---/-->|     mem_addr |                      |-----/----------> VGA_R
--    RESET_N   >----*-->|               |   6   |--------/---->|                      |     8
--                       |              Y|---/-->|       13     |                      |-----/----------> VGA_G
--                       |               |         10    mem_in |                      |     8
--                       |         mem_in|----------/---------->|                      |-----/----------> VGA_B
--                       |               |               mem_wr |                      |     10
--                       |         mem_wr|--------------------->|    (VGA_color.vhd)   |-----/----------> MEM_OUT
--                       +---------------+                      +----------------------+ 
--                         ^   |   ^   ^
--                         |   |   |   +---------------------+
--                         |   |   +---------------------+   |
--                         |   +----------------------+  |   |
--                         +----------------------+   |  |   |
--                       +----------------+       |   |  |   |
--                       | Keyboard       | ready |   |  |   |
--                       | Interface      |-------+   |  |   |
--                       | with ASCII     | ack       |  |   |
--                       |                |<----------+  |   |
--                       |                | scan_code  8 |   |
--    PS2_CLK   >--------|                |------------/-+   |
--                       |                | ascii            |
--    PS2_DATA  >--------| (keyboard.vhd) |------------/-----+
--                       +----------------+            8
--                         
--                                    Functional Block Diagram of the Text Terminal Color Circuit



 LIBRARY IEEE;
   USE IEEE.STD_LOGIC_1164.ALL; -- defines the "std_logic", "std_logic_vector" types of signals and wires.
   USE IEEE.NUMERIC_STD.ALL;    -- defines many arithmetic operators in the form of functions, for signed and unsigned arithmetic
   
 LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL; -- (If any are available/found at all!)
   
 LIBRARY altera_mf; -- This is Altera/Intel's own propietary library pack. 
				    -- It invokes the built-in circuits described in Altera's/Intel's own proprietary Megafunctions
					
 ENTITY VGA_TEXT_TERMINAL_COLOR IS 
    GENERIC(
	  EXT_CLK_FREQ : natural := 50_000_000;
	  EXT_CLK_PERIOD : time := 20.0000 ns;
	  VGA_WIDTH  : natural := 640;
	  VGA_HEIGHT : natural := 480);
	PORT(
	  CLOCK_50M : IN STD_LOGIC;
	  KEY       : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	  SW        : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
	  VGA_PCLK  : OUT STD_LOGIC;
	  VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	  VGA_HS    : OUT STD_LOGIC;
	  VGA_VS    : OUT STD_LOGIC;
	  VGA_BLANK : OUT STD_LOGIC;
	  PS2_CLK   : IN STD_LOGIC;
	  PS2_DAT   : IN STD_LOGIC);
 END ENTITY;
 
 ARCHITECTURE DE10_STANDARD OF VGA_TEXT_TERMINAL_COLOR IS 
    Alias clock: std_logic is CLOCK_50M;
	Alias reset_n: std_logic is KEY(0);
	Constant space : std_logic_vector(6 downto 0) := "0100000"; -- x"20" ascii code 
	Constant cursor : std_logic_vector(6 downto 0):= "1111111"; -- x"7F" ascii code 
	Constant screen_width  : integer := VGA_WIDTH/8; -- each ASCII symbol occupies a 8 x 8 pixel block ..
	Constant screen_height : integer := VGA_HEIGHT/8;-- .. in the 640 x 480 screen resolution (space)
	
	Signal mem_in, mem_out, data : std_logic_vector(9 downto 0);
	Signal mem_addr : std_logic_vector(12 downto 0);
	Signal mem_wr   : std_logic;
	Signal x, xt    : unsigned(6 downto 0); -- for indexing the screen position X [in-character] - 0 to 79
	Signal y, yt    : unsigned(5 downto 0); -- for indexing the screen position Y [in-character] - 0 to 59
	Signal scan_code, ascii : std_logic_vector(7 downto 0);
	Signal code_buf : std_logic_vector(15 downto 0);
	Signal ready, ack : std_logic;
	
	Type state is (clean0, clean1, clean2, clean3, home0, home1,
	               home2, home3, wait_for_KB_ready, shift_code, new_key, 
				   new0, new1, new2, new3, new4, new5, cr0, cr1, cr2, 
				   s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, 
				   BS, TAB, ESC);
	Signal SV : state;
	
 BEGIN 
    VGA_COLOR_inst : Entity work.vga_color ---VGA with font table (VRAMC+VROM)
	port map(
	   clock => clock, 
       reset => not reset_n,
	   mem_addr  => mem_addr,
	   mem_out   => mem_out, 
	   mem_in    => mem_in,
	   mem_wr    => mem_wr,
	   vga_pclk  => VGA_PCLK,
	   vga_hs    => VGA_HS,
	   vga_vs    => VGA_VS,
	   vga_r     => VGA_R,
	   vga_g     => VGA_G,
	   vga_b     => VGA_B,
	   vga_blank => VGA_BLANK
    );
	mem_addr <= std_logic_vector(y) & std_logic_vector(x);
	
	PS2_KEYBOARD_inst : entity work.keyboard 
	port map(
	   clock      => clock,
	   reset      => not reset_n,
	   scan_code  => scan_code,
	   ascii_code => ascii,
	   ready      => ready, 
	   ack        => ack,
	   ps2clk     => PS2_CLK,
	   ps2data    => PS2_DAT);
	
	TERMINAL_proc : PROCESS(clock, reset_n) IS 
	-- 
	BEGIN
	   IF(reset_n = '0') THEN 
	      code_buf <= "11110000--------"; -- init the old byte (15 downto 8) with a break code's initial byte - x"F0"
	      ack <= '0';
	      mem_wr <= '0';
		  data <= (others => '0');
		  mem_in <= (others => '0');
		  x <= to_unsigned(0,7); -- initialization of
		  y <= to_unsigned(0,6); -- x = 0 and y = 0
		  xt <= to_unsigned(0,7);
		  yt <= to_unsigned(0,6);
		  SV <= clean0;
	   ELSIF(RISING_EDGE(clock)) THEN 
	      CASE SV IS 
		     -----------------------------------------------------------------------------------
	         WHEN clean0 => -- clean the screen first, with (spaces)
	            mem_in <= SW(2 downto 0) & space;
				mem_wr <= '1';
				SV<= clean1;
			 WHEN clean1 =>
			    x <= x+1;
				SV<= clean2;
		     WHEN clean2 =>
			    mem_wr <= '0';
				if(x > screen_width-1) then 
				   x <= to_unsigned(0, 7);
				   y <= y + 1;
				   SV <= clean3;
				else 
				   SV <= clean0;
				end if;
			 WHEN clean3 =>
			    if(y > screen_height-1) then 
				   SV <= home0;
				else 
				   SV <= clean0;
				end if;
			 ---------------------------------------------------------------------------------------	
			 WHEN home0 => -- move the cursor home (0,0) - top-left section of the screen.
			    xt <= to_unsigned(0, 7);
			    yt <= to_unsigned(0, 6);
				SV <= home1;
			 WHEN home1 => -- draw the cursor
			    x <= xt;
			    y <= yt; 
			    mem_wr <= '1'; 
				mem_in <= SW(2 downto 0) & cursor;
				SV <= home2;
			 WHEN home2 => -- (idle state for writing)
			    SV <= home3;
			 WHEN home3 =>
			    mem_wr <= '0';
				SV <= wait_for_KB_ready;
			 -----------------------------------------------------------------------------------------
			 WHEN wait_for_KB_ready =>
			   if(ready = '1') then 
			      SV <= shift_code;
			   else 
			      ack <= '0';
			      SV <= home1;
			   end if;
			 ------------------------------------------------------------------------------------------
			 WHEN shift_code => 
			    code_buf <= code_buf(7 downto 0) & scan_code;
				SV <= new_key;
			 WHEN new_key => 
			    ack <= '1'; 
			    if(code_buf(15 downto 8)/= X"F0" and -- check if, this is a "break code" in a passed instance) 
			       code_buf( 7 downto 0)/= X"E0" and -- check if, this is a 1st byte of a multy-byte "scan code" 
			       code_buf( 7 downto 0)/= X"F0") then -- check if, this is a "break codes"  just comming in)    
			       SV <= new0; -- if not, then this is a "make code". valid ASCII received
			    else 
			       SV <= wait_for_KB_ready;   
			    end if; 
			 ------------------------------------------------------------------------------------------------
			  WHEN new0 =>
			     if(ascii = x"0D") then -- Take different action if CR
			        SV <= cr0;
			     elsif(ascii = x"08") then -- Backspace 
			        SV <= BS;
			     elsif(ascii = x"09") then -- TAB 
			        SV <= TAB;
			     elsif(ascii = x"1B") then -- ESC 
			        SV <= ESC;
			     else 
			        SV <= new1;
			     end if;
			  WHEN new1 =>
			     x <= xt;
				 y <= yt;
				 mem_in <= SW(2 downto 0) & ascii(6 downto 0);
			     mem_wr <= '1';
				 SV <= new2; 
			  WHEN new2 => -- idle/wait for 1 cycle write
			     SV <= new3;
			  WHEN new3 =>
                 mem_wr <= '0';			  
				 xt <= xt + 1;
				 SV <= new4;
			  WHEN new4 => -- End of line ?
				 if(xt > screen_width-1) then 
				    xt <= to_unsigned(0,7);
					yt <= yt+1;
					SV <= new5;
				 else 
				    SV <= home1;
				 end if;
			  WHEN new5 => -- End of field (display area)?
			     if(yt > screen_height-1) then 
				    SV <= s0;
			     else 
				    SV <= home1; 
			     end if;
			  ------------------------------
			  -- Carriage Return (CR)
			  ------------------------------
			  WHEN cr0 => -- first, erase the sreen cursor (block character) at the current position
			     x <= xt;
				 y <= yt;
				 mem_in <= SW(2 downto 0) & space;
				 mem_wr <= '1';
				 SV <= cr1;
			  WHEN cr1 =>  -- idle/wait for 1 cycle write
			     SV <= cr2;
			  WHEN cr2 =>  -- then , move the screen cursor, at the next line , at the left most positon
			     mem_wr <= '0';
			     xt <= to_unsigned(0,7);
			     yt <= yt+1;
			     SV <= new5;
			  ------------------------------
			  -- Scrolling
			  ------------------------------
              WHEN s0 => 
			     x <= to_unsigned(0,7);
				 y <= to_unsigned(1,6);
				 SV <= s1;
			  WHEN s1 =>
			     mem_wr <= '0';
				 SV <= s2;
			  WHEN s2 => 
			     data <= mem_out;  -- Read back the character
				 y <= y - 1;
				 SV <= s3;
			  WHEN s3 =>   
			     mem_in <= data;  -- Write to the line above
				 mem_wr <= '1';
				 SV <= s4;
			  WHEN s4 =>
			     SV <= s5; 
			  WHEN s5 => 
			     mem_wr <= '0';
				 y <= y + 1;
				 x <= x + 1;
				 SV <= s6;
			  WHEN s6 =>
			     if(x > screen_width-1) then 
				    x <= to_unsigned(0,7);
					y <= y + 1;
					SV <= s7;
				 else 
				    SV <= s1; 
				 end if;
			  WHEN s7 =>
			     if(y > screen_height-1) then 
				    SV <= s8;
				 else 
				    SV <= s1;
				 end if;
			  WHEN s8 => -- Clear the last line 
                 x <= to_unsigned(0, 7);
                 y <= y - 1;
                 SV <= s9;
			  WHEN s9 =>
			     mem_wr <= '1';
				 mem_in <= SW(2 downto 0) & space; -- filled with space x"20"
				 SV <= s10;
			  WHEN s10 => 
			     SV <= s11; 
			  WHEN s11 =>
			     mem_wr <= '0';
				 x <= x + 1;
			     SV <= s12;
			  WHEN s12 => 
			     if(x > screen_width-1) then 
				    xt <= to_unsigned(0,7); -- last line 
					yt <= to_unsigned(59,6);
					SV <= home1;
				 else 
				    SV <= s9; 
				 end if;
			  WHEN BS | TAB | ESC => 
			     SV <= wait_for_KB_ready;  
			  WHEN OTHERS =>
			     SV <= wait_for_KB_ready;  
	      END CASE;
	   END IF;
	END PROCESS;
	
 END ARCHITECTURE;