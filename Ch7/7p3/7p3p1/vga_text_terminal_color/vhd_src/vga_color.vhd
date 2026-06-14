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
--                                   Functional block diagram of the VGA interface ("VGA_font") with a built-in bitmap font table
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
-- 7.1.3 ROM: 1-PORT 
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
-- 7.1.4 DESIGN OF VGA INTERFACE WITH BUILT-IN FONT TABLE 
-- 
-- The VHDL file "VGA_FONT.vhd" is shown below. The major difference between this and the "VGA_MEM.vhd" is the inclusion of the font table. The description is quite straightforward and can be easily
-- followed from the first figure above.
--
--  ......
--  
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
--          |                  |                       7/     +------->|    13     |                     |     char(6:0) |-/-->|address    |        |  /     |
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

 
 LIBRARY IEEE;
   USE IEEE.STD_LOGIC_1164.ALL;
   USE IEEE.NUMERIC_STD.ALL;

 LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL;            -- (If any are available/found at all!)

 -- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)
 
 ENTITY VGA_COLOR IS 
    GENERIC(
      EXT_CLK_FREQ : natural := 50_000_000;
	  EXT_CLK_PERIOD : time := 20.0000 ns;
	  VGA_WIDTH  : natural := 640;
	  VGA_HEIGHT : natural := 480);
    PORT(
      CLOCK    : IN  STD_LOGIC;
	  RESET    : IN  STD_LOGIC;
	  MEM_ADDR : IN  STD_LOGIC_VECTOR(12 DOWNTO 0);
	  MEM_OUT  : OUT STD_LOGIC_VECTOR( 9 DOWNTO 0);
	  MEM_IN   : IN  STD_LOGIC_VECTOR( 9 DOWNTO 0);
      MEM_WR   : IN  STD_LOGIC;
      VGA_PCLK : OUT STD_LOGIC;
	  VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
      VGA_VS   : OUT STD_LOGIC;	  
      VGA_HS   : OUT STD_LOGIC;
      VGA_BLANK: OUT STD_LOGIC);	
 END ENTITY;
 
 ARCHITECTURE DE10_STANDARD OF VGA_COLOR IS 
    signal pclock   : std_logic;
	signal char     : std_logic_vector(9 downto 0);
	signal c        : std_logic_vector(2 downto 0);
	signal X        : std_logic_vector(9 downto 0);
	signal FX1, FX2 : std_logic_vector(2 downto 0);
	signal Y        : std_logic_vector(8 downto 0);
	signal FY       : std_logic_vector(2 downto 0);
	signal font     : std_logic_vector(0 to 7);
	signal b1, b2, blank : std_logic;
	signal hs1, hs2, hs3, vs1, vs2, vs3 : std_logic;
   
 BEGIN 
    VGA_PLL_inst : entity work.vga_pll 
	port map(
       refclk   => CLOCK,   -- expected input clock: 50 [MHz]
       rst      => RESET,    
       outclk_0 => pclock); -- output clock: 25.197 [MHz]
    -- Assing/Drive the VGA_PCLK 
	VGA_PCLK <= pclock; 
	
    VGA_VRAM_inst : entity work.vga_vramc 
	port map(
	   address_a => Y(8 downto 3) & X(9 downto 3),
	   address_b => MEM_ADDR,
	   clock_a	 => pclock,
	   clock_b	 => clock,
	   data_a	 => (others => '-'),
	   data_b	 => MEM_IN,
	   wren_a	 => '0',
	   wren_b	 => MEM_WR,
	   q_a	     => char,
	   q_b	     => MEM_OUT);
    
	FONT_TABLE_inst : entity work.vga_vrom 
	port map(
	  address => char(6 downto 0) & FY, 
	  clock	  => pclock, 
	  q	      => font);
    
	TIMING_CIRCUIT_proc : PROCESS(RESET, pclock) IS 
	   variable hcount : integer range 0 to 800; -- |      c      |       d       |        a      |       b      |
	                                             -- |0         639|640         655|656         751|752        799|
	   variable vcount : integer range 0 to 525; -- |      vc     |      vd       |       va      |      vb      |
	                                             -- |0         479|480         489|490         491|492        524|
	BEGIN 
	   IF(RESET = '1')THEN 
	      VGA_HS <= '1'; 
		  VGA_VS <= '1';
		  VGA_BLANK <= '0';
		  X <= (others => '0'); Y <= (others => '0');
		  FX1 <= (others => '0');  FX2 <= (others => '0'); 
		  FY <= (others => '0');
		  hcount := 0; vcount := 0;
		  hs3 <= '1';  hs2 <= '1';  hs1 <= '1'; 
		  vs3 <= '1';  vs2 <= '1';  vs1 <= '1'; 
		  b2 <= '0'; b1 <= '0';
		  c <= (others => '0'); -- do not enable/allow the display of color (initially)
	   ELSIF(RISING_EDGE(pclock)) THEN 
	      If(hcount >= 0 and hcount < 800) Then 
		     hcount := hcount + 1;
		  Else
		     hcount := 0;
			 If(vcount >= 0 and vcount < 525) Then 
			    vcount := vcount + 1;
			 Else 
                vcount := 0;			 
			 End If;	
		  End If;
		  
		  If(hcount >= 0 and hcount <= VGA_WIDTH-1) and (vcount >= 0 and vcount <= VGA_HEIGHT-1) Then 
		     X  <= std_logic_vector(to_unsigned(hcount, 10));
		     Y  <= std_logic_vector(to_unsigned(vcount,  9));
			 B1 <= '1'; -- don't blank the screen when in the zone - allow the display to show pixels
		  Else 
		     B1 <= '0'; -- blank the screen when not in range -
		  End If;
		  FX2 <= FX1; FX1 <= X(2 downto 0); FY <= Y(2 downto 0);
		  VGA_BLANK <= B2; B2 <= B1;
		  
		  -- VGA_HS handling --
		  if(hcount = 656)then 
		     hs1 <= '0';  
		  elsif(hcount = 752)then 
		     hs1 <= '1';
		  end if;
		  VGA_HS <= hs3; hs3 <= hs2; hs2 <= hs1;
		  
	      -- VGA_VS handling --	  
		  if(vcount = 490)then 
		     vs1 <= '0';  
		  elsif(vcount = 492)then 
		     vs1 <= '1';
		  end if;
		  VGA_VS <= vs3; vs3 <= vs2; vs2 <= vs1;
		  
		  -- Handle the "c" signals for color 
		  c(2) <= char(9);
		  c(1) <= char(8);
          c(0) <= char(7);
		  
	   END IF;
	END PROCESS;
	
	-- Combinatorial part for driving the R,G,B signals of the VGA , based on the "font table" and the "MUX"
	VGA_R <= (others => c(2) AND font(to_integer(unsigned(FX2))));
	VGA_G <= (others => c(1) AND font(to_integer(unsigned(FX2))));
	VGA_B <= (others => c(0) AND font(to_integer(unsigned(FX2))));
 
 END ARCHITECTURE;
 
 
 