-- ADVANCED DIGITAL DESIGN EXAMPLES --
--
-- This chapter will introduce several advanced design examples such as PS/2 mouse interface, video interface with external SRAM, hardware mouse pointer/cursor support, fixed-point arithmetic circuits, and 
-- floating-point arithmetic circuits. These designs will be presented as part of a digital system that draws fractal images from the Mandelbrot set. The PS/2 mouse will be used as a pointing device and its 
-- buttons for zoom in and zoom out functions. The external SRAM on DE1 and DE2-115 boards and the internal (on-chip) RAM on DE10-Standard boards are used as the video memory to provide an 8-bit color depth with 
-- the full VGA 640 x 480 resolution for displaying the fractal images. DE1-SoC does not have either SRAM or SDRAM on FPGA side, but its internal memory size is sufficient to support the color depth and 
-- resolution requirements. The VGA interface will also support a hardware mouse pointer/cursor so that the PS/2 mouse can be a true pointing device. The calculations of Mandelbrot set will be carried out 
-- first with fixed-point arithemetic on complex numbers. Next, Altera's double precision floating-point arithmetic circuits are introduced to privide much needed calculation precision and hence the fractal 
-- image resolution. The figure below shows the functional block diagram of this Mandelbrot digital system.
--
--                                                                                            +----------------------+ 
--                +-------------------------------------------------------------------------->|    VGA interface     |----------------> VGA_PCLK
--                |                                                                           |      with SRAM       |----------------> VGA_HS
--                |  +----------------------------------------------------------------------->|         and          |----------------> VGA_VS 
--                |  |   +---------------------------------------+                            |       hardware       |----------------> VGA_BLANK
--  CLOCK_50M >---*--+-->| FSM                                   |   10                       |     mouse cursor     |     8
--                |  |   | Mandelbrot                           X|---/-->|           mem_addr |                      |-----/----------> VGA_R
--    RESET_N >---+--*-->|                                       |   9   |------/------------>|                      |     8
--                |  |   |                                      Y|---/-->|     19             |                      |-----/----------> VGA_G
--                |  |   |                                       |           8         mem_in |                      |     8
--                |  |   |                                 mem_in|-----------/--------------->|                      |-----/----------> VGA_B
--                |  |   |                                       |                     mem_wr |                      |
--                |  |   |                                 mem_wr|--------------------------->|    (VGA_SRAM.vhd)    |
--                |  |   +---------------------------------------+                            |                      |-----/----------> SRAM_ADDR
--                |  |      ^    ^      |            ^    ^                                   |                      |    18
--                |  |      |    |      |            |    |                                   |                      |--------/-------> SRAM_DQ
--                |  |      |zin |zout  |ack         |    |                     10    mouse_x |                      |       16
--                |  |      |    |      v            *----+---------------------/------------>|                      |----------------> SRAM_WE_N
--                |  |   +----------------+          |    |                                   |                      |----------------> SRAM_UB_N
--                |  |   | FSM            |          |    |                     10    mouse_y |                      |----------------> SRAM_LB_N
--                |  *-->| Mouse          |          |    *---------------------/------------>|                      |----------------> SRAM_OE_N
--                |  |   | zoom           |          |    |                                   |                      |----------------> SRAM_CE_N
--                *--+-->|                |          |    |                                   +----------------------+
--                |  |   |                |          |    |
--                |  |   |                |          |    |
--                |  |   |                |          |    |
--                |  |   |                |          |    |                            
--                |  |   +----------------+          |    |                         |\                        +--------------+
--                |  |      ^          ^             |    |                         | \              +------->| sevenseg_mod |----> HEX0
--                |  |      |          |             |    |        "buSy"           |  \             |        +--------------+
--                |  |      |lb        |rb           |    |       X"B154" --------->|   |            |        +--------------+
--                |  |      |          |             |    |                         | M |   disp     +------->| sevenseg_mod |----> HEX1
--                |  |      |          |             |    |                         | U |----/------>|        +--------------+ 
--                |  |      |          |             |    |      ("D0nE")           | X |    16      |        +--------------+
--                |  |      |          |             |    |       X"D0AE" --------->|   |            +------->| sevenseg_mod |----> HEX2
--                |  |   +-----------------+ mouse_x |    |                         |  /             |        +--------------+ 
--                |  |   | left_    right_ |---/-----+    |                         | /^             |        +--------------+
--                |  +---| button   button |  10          |                         |/ |             +------->| sevenseg_mod |----> HEX3
--                |      |                 |      mouse_y |                            |                      +--------------+ 
--                +------|   PS/2 Mouse    |----/---------+                            |
--                       |   Interface     |   10                                      |
--    PS2_CLK   >--------|                 |                done                       |
--                       |                 |-------------------------------------------+
--    PS2_DATA  >--------| (ps2mouse.vhd)  |                         
--                       +---------------- +
--                         
--                                           Fig.9.1.     Functional Block Diagram of the Mandelbrot system
--
-- 9.1. PS/2 Mouse Interface Design
--
-- Mouse device is mostly used as a pointing device that allows users to directly interact with objects on the video sceen. Therefore, mouse device is almost always tied to the graphic video. Compare 
-- to the keyboard, the mouse device simply gives X-Y movements with some button activities. Keyboard and mouse are usually used together because they complement each other in their functions. Over the 
-- years, mouse devices have been interfaced using PS/2, RS-232 and now commonly with USB. As USB mouse devices are more common now, we may need a USB to PS/2 adapter to use them on the DE1, DE1-SoC, 
-- DE1-SoC, DE10-Standard, DE2-115 boards. The PS/2 mouse will use the PS/2 port on the DE boards. The PS/2 port on the DE10-Standard support two PS/2 devices being connected at the same time.
--
-- The figure below shows the functional block diagram of the PS/2 mouse interface design. In this case, a two-way communication with the mouse device is necessary and so "PS2_CLK" and "PS_DAT" are 
-- considered bidirectional signal lines in this design. The tri-state buffers to establish the interface to the bidirectional lines are designed similar to those for I2C ports in Chapter 8. Unlike in the 
-- case of the keyboard interface, this mouse interface requires a FSM to go through the complex initialization process so the mouse is configured properly for normal operations. This is because, unlike 
-- the keyboard a mouse device will not send any mouse movement data by default and must be configured to do so. Also, the mouse movement data is sent in a 3-byte packet that requires re-packing, as we 
-- will see later. Hence, the design decision is to add one more step to the FSM "mouse_controller" such that it will maintain the current mouse position and update it with the received movement data. 
-- The result is that the mouse interface will output the "mouse_x" and "mouse_y" for the current mouse position on screen. There is no need for handshaking as "mouse_x" and "mouse_y" are always current. 
-- The "left_button" and "right_button" outputs are updated similarly.
--
--   RESET -------->|                                             +-------------+                  +-------------------+
--                  | (to all circuits)                           |             |            txbuf |                   |
--   CLOCK -------->|                            ps2datb          |   PS/2      |<-------/---------|                   |
--                                     +--------------------------|             |        8         |                   |                           Mouse_x  (value takes screen 'X' pixel position : 0 to 639)
--                                     |                          | transmitter | tdone            |                   |--------------------------> 
--                                     |                          |             |----------------->|                   |
--                                     v /|             ps2clkd   |             |                  |                   |                           Mouse_y  (value takes screen 'Y' pixel position : 0 to 479)
--                                     o/ |                +----->|             |               RT |                   |-------------------------->
--                                     /  |                |      |             |<------*----------|       FSM         |
--   PS2_DAT <------->*<--------------<   |------ '0'      |      +-------------+       |          |                   |                           Left_button
--                    |                \  |                |                            |          |                   |-------------------------->
--                    |                 \ |                |                            |          |       Mouse       |
--                    |              |\  \|                |      +-------------+       |          |     controller    |                           Right_button
--                    |              | \                   |      |             |       |          |                   |-------------------------->
--                    |              |  \      ps2_dat     |      |    PS/2     |       |          |                   |
--                    +------------->|   >-----------------+----->|             |<------+          |                   |
--                                   |  /                  |      |   receiver  |                  |                   |
--                                   | /                   |      |             |                  |                   |
--                                   |/                    |      |             | rxbuf  8         |                   |
--                                                         |      |             |--------/-------->|                   |        
--                                   |\                    |      |             |                  |                   |        
--                                   | \                   |      |             |                  |                   |        
--                                   |  \    +--------+    |      |             | rdone            |                   |--------+
--   PS2_CLK <------->*<-------------|   >---|debounce|----*----->|             |----------------->|                   |        |
--                    |              |  /    +--------+  ps2clkd  |             |                  |                   |        |
--                    |              | /                          |             |                  +-------------------+        |
--                    |              |/  /|                       +-------------+                                               |
--                    |                 / |                                                                                     |
--                    |                /  |                                                                                     |
--                    +---------------<   |------ '0'                                                                           |
--                                     \  |                                                                                     |
--                                     o\ |                                                                                     |
--                                     ^ \|                                                                                     |
--                                     |                                                                                        |
--                                     |                                          ps2clkb                                       |
--                                     +----------------------------------------------------------------------------------------+
--
--
--       Fig.9.2.   Functional Block Diagram of the PS/2 mouse interface design with a PS/2 transmitter and a PS/2 receiver. The PS/2 signals: PS2_CLK and PS2_DAT are bidirectional. 
--
-- The "PS2_CLK" will always be generated by the PS/2 mouse device just as in the case of the PS/2 keyboard. Therefore, the "PS/2 receiver" in the above figure is exactly the same as that for the keyboard
-- found in Chapter 5. The "PS/2 transmitter", on the other hand, will have to use the "PS2_CLK" and "PS2_DAT" in the other direction. To transmit one byte to the PS/2 device, "PS2_CLK" is first forced to 
-- '0' for about 100 [us]. This will inform the PS/2 device that a transmission of one byte of data is coming next. Remember that "PS2_CLK" is generated by the mouse device and so this is the only time  
-- "PS2_CLK" is used in the opposite direction. After the 100 [us] of forced '0', the "PS2_CLK" line is released so the clock signals from the device is available again and the transmission will still use 
-- the "PS2_CLK". In the above Figure, this is accomplished by a signal called "ps2clkb". However, this signal will be generated by the "Мouse controller" not by the "transmitter". Forcing "PS2_CLK" = '0' 
-- is to indicate the beginning of a transmission, not part of the actual transmission itself.
--
-- Since PS/2 mouse will continously send "PS2_CLK", forcing "PS2_CLK" to '0' creates a collision of signals. This is why the PS/2 signal lines on the DE boards are all connected to the FPGA with a resistor 
-- in series. This can be seen from the DE boards' schematics or from some of the figures in Chapter 5. The figure below shows the detailed view of the "PS2_CLK" signal line as it appears on the DE board as
-- well as the tri-state buffer in the mouse interface design. When "ps2clkb" = '0', the tri-state buffer is enabled and will force a '0' onto the "PS2_CLK" line. We may imagine that the mouse device has a 
-- buffer on the other side to output the "PS2_CLK" signal, which goes from '0' to '1' and then back to '0' periodically. The collision occurs when the mouse was supposed to force "PS2_CLK" = '1' but the 
-- tri-state buffer is output a '0'. This essentially forms a "short circuit" since one side has a voltage level near Vdd and the other side is at GND. The 120 [Ohms] resistor in series will prevent excessive 
-- flow of current during the collision.
--        
--                                
--                                   Vdd /
--                                      /|                   DE board | Cyclone FPGA
--                                       |                       <--  |  -->
--                                      +-+                           |
--                                      | |                           |
--                                      | |                           |
--                                      | | R = 2 [kOhms]             |
--										| |                           |
--										+-+                           |
--                                       |                            |                   |\   
--                                       |       R = 120 [Ohms]       |                   | \   
--                                       |      +---------+           |                   |  \ 
--     PS2_CLK ------------------------->*------|         |-----------*<-------->*------->|   >---------- PS2_CLK
--                                              +---------+           |          ^        |  / 
--                                                                    |          |        | /  
--                                                                    |          |        |/  /|   
--                                                                    |          |           / | 
--                                                                    |          |          /  | 
--                                                                    |          +---------<   |----- '0'
--                                                                    |                     \  | 
--                                                                    |                     o\ | 
--                                                                    |                     ^ \| 
--                                                                    |                     |
--                                                                    |                     |
--                                                                    |                   
--                                                                    |                   ps2clkb  
--
--
--  Fig.9.3. Interface to the "PS2_CLK" signal line on the DE board and its relation to the tri-state buffer on the mouse interface.
--
-- Since the PS/2 transmitter and receiver do not work at the same time, the FSM "Mouse controller" will issue a signal called "RT" to make sure of that. When "RT" = '0' the receiver is working and the transmitter 
-- is in its "reset" state, and vice versa. In the previous PS/2 receiver design for the keybooard, we ignored the parity bit during the reception of data. We will inherit this simplified design from the keyboard 
-- interface for the receiver. However, for the trasnmiter, this step cannot be ommited. The PS/2 data format as shown in the figure in Chapter 5, will send one byte data with LSb first, followed by a parity bit. 
-- This parity bit is an odd parity bit such that when we count the 1's in all 9 bits (8-bit data plus a parity bit), the number of 1's is always an odd number. This is accomplished by calculating the XNOR of the 
-- eight data bits. The XNOR is not directly supported in VHDL and therefore, we use a comination of NOT and XOR in the description.
--
--    ----------------------------------------------
--    -- The PS/2 mouse transmitter 
--    ----------------------------------------------
--    transmitter : process(ps2clkd, RESET, RT) is 
--       -- -1 => start bit, 0-7 => data bits,
--       --  8 => parity bit, 9 => stop bit 
--       variable index : integer range -1 to 9;
--    begin 
--       if(RESET= '1' or RT='0') then   -- "RT" = '0' the receiver is working
--          index := -1;
--          tdone <= '0';
--          ps2datb <= '1';
--       elsif(index = -1) then  -- issue a start bit = '0'
--          ps2datb <= '0';
--          index := index + 1;
--       elsif(falling_edge(ps2clkd)) then  -- Shift-out/Write data on Falling Edge ...
--          if(index >= 0 and index < 8) then     -- data bits 0 to 7 (from LSb to MSb)
--             ps2datb <= txbuf(index);   
--             index := index + 1;
--          elsif(index = 8) then   -- parity bit (odd)
--             ps2datb <= not(txbuf(7) xor txbuf(6) xor txbuf(5) xor txbuf(4) xor txbuf(3) xor txbuf(2) xor txbuf(1) xor txbuf(0)); 
--             index := index + 1;
--          elsif(index = 9) then   -- issue a stop bit = '1'
--             ps2datb <= '1';    
--             tdone <= '1';
--             index := -1;
--          end if;
--       end if;
--    end process transmitter;
--      
--  ----------------------------------------------
--  -- The PS/2 mouse receiver 
--  ----------------------------------------------
--  receiver : process(ps2clkd, RESET, RT) is 
--     -- -1 => start bit, 0-7 => data bits,
--     --  8 => parity bit, 9 => stop bit 
--     variable index : integer range -1 to 9;
--  begin 
--     if(RESET = '1' or RT='1') then   -- "RT" = '1' the transmitter is working
--        index := -1;
--        rxbuf <= (others => '0');
--        rdone <= '0';
--     elsif(rising_edge(ps2clkd)) then -- Sample/Read data on the Rising Edge ...
--        if(index = -1) then  -- idle condition
--           if(PS2_DAT = '0') then   -- wait till start bit = '0' is acquired
--              index := index + 1; 
--           end if;
--           rdone <= '0';
--        elsif(index >= 0 and index < 8) then     -- data bits 0 to 7 (from LSb to MSb)
--           rxbuf(index) <= PS2_DAT;   
--           index := index + 1;
--        elsif(index = 8) then   -- parity bit (odd)
--           -- parity bit ignore 
--           index := index + 1;
--        elsif(index = 9) then   -- stop bit 
--           if(PS2_DAT = '1') then    -- wait till stop bit = '1' is acquired
--              rdone <= '1';
--              index := -1;
--           end if;
--        end if;
--     end if;
--  end process receiver;
--  
-- 
-- These two designs (receiver and trasmitter) show us that the definition of "PS2_CLK" and "PS2_DAT" as bidirectional lines require the support of the interfacing circuits to make them a reality. 
-- PS/2 keyboard interface design used only one direction and thus a simplified design. In that case, the bidirectional line definition is not violated but simply not reinforced. 
-- 
-- 
-- 9.1.2. PS/2 PROTOCOL FOR MOUSE 
-- 
-- The basic PS/2 protocol has been introduced in Chapter 5 with respect to the keyboard interface. However, for the keyboard interface, we implemented only the receiver part since we treated the keyboard
-- purely as a read-only or input-only device. Both keyboard and mouse will perform a power-up self-test and report the self-test status. When we designed the keyboard interface, we ignore the self-test 
-- success code x"AA" sent by the keyboard device in the design. By default, the keyboard will send the scan codes without any further command, and thus no reason to transmit any command to the keyboard.
-- Unfortunately, by default, the mouse device will not report anything. Therefore, we must send the appropriate commands to enable the mouse report.
--
-- Similar to the keyboard, the mouse will perform a power-up self-test once the power is turned on. Upon the completion of the self-test a success code, x"AA", will be sent to the host. Instead of waiting 
-- for the self-test report, the FSM "mouse_controller" was designed to force trasnmit a reset command x"FF" followed by a x"F4" command to enable data reeporting of the PS/2 mouse device. As explained 
-- earlier, the transmission of one byte to the mouse starts with forcing "PS2_CLK" = '0' for about 100 [usec]. The following sequence of eventts will properly initialize the mouse device:
--
--    1. Force "PS2_CLK" = '0' for about 100 [us] to stop the mouse device from transmitting data on "PS2_DAT". 
--
--    2. Send x"FF" = mouse reset, to force the mouse device to perform self-test and restore default. 
--
--    3. Wait for the mouse device to send back three bytes in the following order:
--       (1.) x"F4" = acknowledgment of command rection, 
--       (2.) x"AA" = self-test pass, and 
--       (3.) x"00" = Mouse ID.
--
--    4. Force "PS2_CLK" = '0' for about 100 [us] again.
--  
--    5. Send x"F4" = enable data reporting. 
--     
--    6. Wait for the mouse device to send back x"F4" = acknowledgement of command reception. 
--
-- At any step, if the incorrect mouse response was received, we need to start all over again. The mouse device can accept many different commands, but we simply use the default values without any change. 
-- The flowchart of the first part of the FSM "mouse_controller" is shown in the figure below. There the initialization and configuration of the mouse device as described above are implemented. Once these six 
-- steps have been completed, the FSM moves on to the "Packet" part of the FSM to continously receive the 3-byte packet sent by the mouse for the movement data and the left and right button activities.
-- 
--
--                                   . . .                                                                                   +-----------------------+<---------------------+
--                                 .       .          +-------------------------------------------------------------+        |                       |                      |
--                                .   rst   .         |                                                             |        |                       v                      |
--                                 .       .          |                                                             |        |     no        -------------------            |
--                                   . . .            |             +---------------------------+                   |        |<-------------/     100 [us] ?    \           |
--                                     |              |             |                           |                   |        |              \                   /           |
--         +-------------------------->|<-------------+             |           +-------------->|                   |        |               -------------------            |
--         |                           |                            |           |               v                   |        |                       |                      |
--         |                           v                            |           |  no   -------------------         |        |                       | yes                  |
--         |           +-------------------------------+            |           +------/    rdone = 1 ?    \        |        |                       |                      |
--         |           |  RT <= '0' : no transmission  |            |                  \                   /        |        |                       v                      |
--         |           |  ps2clkb <= '0'               |            |                   -------------------         |        |         +---------------------------+        |
--         |           +-------------------------------+            |                           |                   |        |         |  RT <= '1' : transmission |        |
--         |                           |                            |                           | yes               |        |         |       ps2clkb <= '1'      |        |
--         |   +---------------------->|                            |                           |                   |        |         |       txbuf <= x"F4"      |        |
--         |   |                       |                            |                           v                   |        |         +---------------------------+        |
--         |   |                       v                            |                   -------------------    no   |        |                       |                      |
--         |   |      no     -------------------                    |                  /  rxbuf = x"AA" ?  \------->|        |     +---------------->|                      |
--         |   +------------/     100 [us] ?    \                   |                  \                   /        |        |     |                 v                      |
--         |                \                   /                   |                   -------------------         |        |     |  no   -------------------              |
--         |                 -------------------                    |                           |                   |        |     +------/      tdone ?      \             |
--         |                           |                            |                           |                   |        |            \                   /             |
--         |                           | yes                        |                           | yes               |        |             -------------------              |
--         |                           |                            |                           |                   |        |                       |                      |
--         |                           v                            |                           |                   |        |                       | yes                  |
--         |             +---------------------------+              |                           |                   |        |                       v                      |
--         |             |  RT <= '1' : transmission |              |                           |                   |        |                +-------------+               |
--         |             |       ps2clkb <= '1'      |              |                           |                   |        |                |  RT <= '0'  |               |
--         |             |       txbuf <= x"FF"      |              |                           |                   |        |                +-------------+               |
--         |             +---------------------------+              |                           |                   |        |                       |                      |
--         |                           |                            |                           |                   |        |                       |                      |
--         |         +---------------->|                            |                           |                   |        |                       |                      |
--         |         |                 v                            |         +---------------->|                   |        |     +---------------->|                      |
--         |         |  no   -------------------                    |         |                 |                   |        |     |                 v                      |
--         |         +------/      tdone = 1 ?  \                   |         |                 |                   |        |     |  no   -------------------              |
--         |                \                   /                   |         |                 |                   |        |     +------/      rdone = 1?   \             |
--         |                 -------------------                    |         |                 |                   |        |            \                   /             |
--         |                           |                            |         |                 |                   |        |             -------------------              |
--         |                           | yes                        |         |                 v                   |        |                      |                       |
--         |                           v                            |         |  no   -------------------           |        |                      | yes                   |
--         |                    +-------------+                     |         +------/      rdone = 1?   \          |        |                      |                       |
--         |                    |  RT <= '0'  |                     |                \                   /          |        |                      v                       |
--         |                    +-------------+                     |                 -------------------           |        |             -------------------              |
--         |                           |                            |                          |                    |        |            /  rxbuf = x"F4"?   \-------------+   
--         |                           |                            |                          | yes                |        |            \                   /          
--         |                           |                            |                          |                    |        |             -------------------           
--         |         +---------------->|                            |                          v                    |        |                      | yes
--         |         |                 v                            |                 -------------------   no      |        |                      v
--         |         |  no   -------------------                    |                /  rxbuf = x"00" ?  \--------->+        |                    . . .    
--         |         +------/      rdone = 1?   \                   |                \                   /                   |                  .       .  
--         |                \                   /                   |                 -------------------                    |                 .  Packet . 
--         |                 -------------------                    |                          |                             |                  .       .  
--         |                          |                             |                          | yes                         |                    . . .    
--         |                          | yes                         |                          v                             |
--         |                          |                             |          +-------------------------------+             |
--         |                          v                             |          |  RT <= '0' : no transmission  |             |
--         |            no   -------------------                    |          |  ps2clkb <= '0'               |             |
--         +<---------------/  rxbuf = x"F4" ?  \                   |          +-------------------------------+             |
--                          \                   /                   |                          |                             |
--                           -------------------                    |                          |                             |
--                                    |                             |                          |                             |
--                                    v yes                         |                          v                             |
--                                    +-----------------------------+                          +-----------------------------+
--                                                                                            
--                  Fig.9.6.  Flowchart of the first part of the FSM "mouse_controller" that initializes and configures the mouse device for data reporting.
--
--                                   . . .                                
--                                 .       .            
--                                .  Packet .                             
--                                 .       .                              
--                                   . . .                     +------------------------+                     +-----------------------------+
--                                     |                       |                        |                     |                             |
--                                     |                       |                        |                     |                             |
--                                     |                       |                        |                     |                             |
--                                     v                       |                        |                     |                             |
--                     +-------------------------------+       |      				    |                     |           				    |          
--                     |       Left_button <= '0'      |       |      +---------------->|                     |           +---------------->|          
--                     |      Right_button <= '0'      |       |      |                 v                     |           |                 v          
--                     |          Mouse_x <= 0         |       |      |  no   -------------------             |           |  no   -------------------  
--                     |          Mouse_y <= 0         |       |      +------/    rdone = 0 ?    \            |           +------/    rdone = 0 ?    \ 
--                     +-------------------------------+       |             \                   /            |                  \                   / 
--                                     |                       |              -------------------             |                   -------------------  
--         +-------------------------->|                       |                        |                     |                             |            
--         |                           |                       |      				    | yes                 |           				    | yes         
--         |                           v                       |      				    |                     |           				    |             
--         |            no   -------------------               |       +--------------->|                     |            +--------------->|             
--         +<---------------/     rdone = 0 ?   \              |       |                v                     |            |                v             
--         |                \                   /              |       |  no   -------------------            |            |  no   -------------------  
--         |                 -------------------               |       +------/   rdone = 1 ?     \           |            +------/   rdone = 1 ?     \ 
--         |                           |                       |              \                   /           |                   \                   / 
--   	   |						   | yes                   |               -------------------            |                    -------------------  
--   	   |						   |                       |                        |                     |                             |            
--         |         +---------------->|                       |                        | yes                 |                             | yes        
--         |         |                 v                       |                        |                     |                             |            
--         |         |  no   -------------------               |                        |                     |                             |            
--         |         +------/      rdone = 1 ?  \              |                        |                     |                             |            
--         |                \                   /              |                        v                     |                             v            
--         |                 -------------------               |              +------------------+            |                   +------------------+    
--         |                           |                       |              |  Byte2 <= rxbuf  |            |                   |  Byte2 <= rxbuf  |    
--         |                           | yes                   |              +------------------+            |                   +------------------+    
--         |                           |                       |                        |                     |                             |            
--         |                           |                       |                        | yes                 |                             | yes        
--         |                           |                       |                        |                     |                             |            
--         |                           v                       |                        v                     |                             v            
--         |                   +----------------+              |                        +---------------------+              +-------------------------------+
--         |                   | Byte1 <= rxbuf |              |                                                             |  Update: Left_button,         |
--         |                   +----------------+              |                                                             |          Right_button,        |
--         |                           |                       |                                                             |          Mouse_x,             |
--         |                           | yes                   |                                                             |          Mouse_y              |
--         |                           |                       |                                                             +-------------------------------+
--         |                           v                       |                                                                            | 
--         |                           +-----------------------+                                                                            | 
--         |                                                                                                                                | 
--         |                                                                                                                                | 
--         |                                                                                                                                |
--         |                                                                                                                                |
--         |                                                                                                                                v
--         +--------------------------------------------------------------------------------------------------------------------------------+
--
--        Fig.9.7.   Flowchart of the second part of the FSM "mouse_controller" that continously receives the 3-byte packet mouse report and update the outputs "left_button", "right_button",
--                                                                                "mouse_x" and "mouse_y".
--
--
-- 9.1.3 DATA PACKET 
--
-- By default, the mouse device typically have a 100 samples/second rate; and one sample is sent in a 3-byte data packet. The "packet" portion of the FSM "mouse_controller" is shown in the figure (immediately) 
-- above. The FSM waits for the rising edge of "rdone" to avoid retrieving incorrect "rxbuf" contents. For the 3-byte packet, this is repeated three times. Then, the data in the packet are utilized to update the
-- outputs for "left_button", "right_button", "mouse_x" and "mouse_y". Since the FSM directly translates the mouse movement to the mouse position on screen, we need to know the screen size. 
--
-- The figure below shows the information in a 3-byte packet mouse report. Most mouse devices have two buttons, while some have a third or the middle button. The bit 0 of byte 1  will go directly to signal 
-- "left_button", while bit 1 of byte 1 will go to signal "right_button". This design of PS/2 mouse interface does not support the middle button and therefore bit 2 of byte 1 is discarded. The X and Y (relative) movement data are 
-- 9-bit signed numbers in 2's complement formtat. Their lower 8-bit (bit 7 to 0) parts are sent as byte 2 and byte 3. Their sign bits (bit 8) are in bits 4 and 5 of byte 1, as shown in the figure below. The bits 
-- 6 and 7 of byte are the overflow flag for X and Y movement data. 
-- 
--                                         Bits:
--     
--              7        6        5        4        3        2        1       0 
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--         |    Y   |    Y   |    Y   |    Y   | always | middle |  right |  left  |
--  Byte 1 |overflow|overflow|  sign  |  sign  |   '1'  | button | button | button |
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--         |                           X movement data                             |
--  Byte 2 |                             (last 8-bit)                              |
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--         |                           Y movement data                             |
--  Byte 3 |                             (last 8-bit)                              |
--         +--------+--------+--------+--------+--------+--------+--------+--------+
--
--                 Fig.9.8.  The 3-byte packet of a mouse device's report
--
-- The positive X movement is when the mouse is moving from left to right, and the negative X movement is the opposite. This is consistent with our VGA screen coordinate. However, a positive Y movement is when the 
-- mouse is moving up, and a negative Y movement is when the mouse is moving down. This is opposite to the VGA screen Y-axis definition. In the hardware design we must convert this to the screen coordinate for the 
-- operations. The following VHDL codes show how the 9-bit X and Y movement data are assembled and sign-extended to 10-bit data, and then converted to integer for arithemtic operations. The sign extension is 
-- necessary since we are dealing with signed numbers here. As explained above, the new X position, "tmpx" = "mouse_X" + "received X movement", and the new Y position, "tmpy" = "mouse_Y" + "received Y movement". 
-- The new X and Y values are placed in "tmpx" and "tmpy" because we need to compare these new positions againsts the screen size before using them to update "mouse_x" and  and "mouse_y".
--
--   tmpx := to_integer(mouse_x) + to_integer(signed(byte1(4)&byte1(4)&byte2)); -- "tmpx" and "mouse_x" are referring to (and have values of) the (absolute) screen positon type data, while the "byte1", "byte2" hold values that are just relative movement. 
--   tmpy := to_integer(mouse_y) - to_integer(signed(byte1(5)&byte1(5)&byte3)); -- "tmpy" and "mouse_y" are referring to (and have values of) the (absolute) screen positon type data, while the "byte1", "byte3" hold values that are just relative movement.  
--
-- The complete VHDL code for the mouse interface is as follows :
--
--  (ps2mouse.vhd)
--   ...
--   .....
--   ...
--
--
-- 9.2. Video interface with Full VGA Resolution
--
-- The Mandelbrot fractal image requires the 640 x 480 VGA full resolution with 256 colors (8-bit) per pixel. The video interface presented in this section uses the external SRAM on the DE1, DE2-115 or internal (onchip) RAM on the
-- DE10-Standard boards as the video memory. The design shown here will thus apply only to DE1, DE2-115 or DE10-Standard. The 640 x 480 VGA with 256 colors requirement means that we need 512K bytes for the video 
-- memory (1024 x 512 x 8). On the DE1 board, there is an Integrated Silicon Solution, Inc. (ISSI) SRAM IS61LV25616 with exactly the same capacity. The SRAM IC chip on the DE1 board was organized as 256K x 16-bit
-- when connected to the Cyclone II FPGA. Fortunately, the SRAM allows writing to individual byte even though the data bus is 16-bit. This is accomplished by using UB_N (/UB) and LB_N (/LB). Since this is an 
-- asynchronous SRAM, there is no clock input: the address and data are not registered as in the built-in RAM from the FPGA. DE2-115 has a 2M bytes SRAM of the same type from the same company: IS61WV102416. 
-- Obviously, we could afford a much higher video size and resolution on DE2-115. For this example design, we will strick with the 640 x 480 VGA standard so it works on both DE1 and DE2-115 boarsd. The SRAM chips 
-- on DE1 and DE2-115 boards differ in sizes (and thus the number of address lines) but are otherwise identical. Therefore, following discussions apply to both boards. As we have seen in Chapter 6 and 7, we need a 
-- dual-port RAM as the video memory to guarantee flawless operations. We need one memory port exclusively used for the VGA timing circuit to scan the video memory for the RGB video signals; while the other memory 
-- port is used by the host FSM. Unfortunately, the SRAMs on DE1 and DE2-115 boards are not dual-port RAMs. Therefore, the design decision is to add circuits to the SRAM interface such that it will operate like a 
-- dual-port memory: with one read-only port and one write-only port.
--
-- DE1-SoC does have (Synchronous Dynamic Dual-Port) DDR3 RAMs but they are for the hard processor side not the FPGA side. The Cyclone V SoC FPGA on DE1-SoC has 4'065'280 internal memory bits. If we use the same 
-- design techniques of mapping video screen to memory space as before, we need 1024 x 512 x 8 = 4'194'304 memory bits. In section 9.2.3. we will introduce a new design technique where the 640 x 480 screen is mapped 
-- to two memories: a 512 x 512 memory and a 128 x 512 memory. We may easily see that 640 = 512 + 128. This design technique essentially split the screen in two and use two video RAMs for one video screen. This new 
-- technique requires only (512 + 128) x 512 x 8 = 2'621'440 memory bits. The Cyclone V SoC FPGA on DE1-SoC board has enough internal memory to accomodate such a video memory design. This design DE1-SoC uses the 
-- internal FPGA memory, and hence, the video RAM is a true dual-port memory.
--
-- On the DE10-Standard board, there is an Integrated Silicon Solution, Inc. (ISSI) SDRAM IS42R16320D with enough capacity to accomodate for all that information. The SDRAM IC chip on the DE10-Standard board is 
-- organized as 32M x 16-bit when connected to the Cyclone V FPGA, which in total provides 64M bytes. But, the IS61LV25616 (on DE1 and DE2 boards) is an ASYNCHRONOUS STATIC RAM - SRAM , while the IS42R16320D on 
-- the DE10-Standard board is a SYNCHRONOUS DYNAMIC RAM, so they are controlled differenly. DE10-Standard board RAM is both dynamic and synchronous, so it must have more complicated control. So for that reason, 
-- for the DE10-Standard we are going to use the same technique as in for the DE1-SoC - using the internal (on-chip) SRAM.
--   
--                               *--------------------------------------------------------------------------------------------------------------------------------> VGA_PCLK
--                               |                                                                                                       
--                               |     (TIMING_CIRCUIT_proc)                         +----+                       +----+                      +----+
--               (vga_pll.qip)   |       +------------+  hs1                         | /\ |    hs2                | /\ |  hs3                 | /\ |           
--                   +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|--------------------->|/__\|--------------> VGA_HS       
--    CLOCK >------->|      |    |pclock |            |                              +----+                       +----+                      +----+
--                   | PLL  |----*------>|   Timing   |                              +----+                       +----+                      +----+
--    RESET >----*-->|      |            |  Circuit   |  vs1                         | /\ |    vs2                | /\ |  vs3                 | /\ |
--               |   +------+            |            |----------------------------->|/__\|---------------------->|/__\|--------------------->|/__\|--------------> VGA_VS
--               |                       |            |                              +----+                       +----+                      +----+
--               *---------------------->|            |                              +----+                       +----+                    
--                                       |            |  b1                          | /\ |    b2                 | /\ |                 
--                                       |            |----------------------------->|/__\|---------------------->|/__\|------------------------------------------> VGA_BLANK
--                                       |            |                              +----+                       +----+
--      	                             |            |                                      +----+                           
--      	                             |            | X   10                   X(0)        | /\ |           x1
--      	                             |      hcount|------/--------*--------------------->|/__\|-------------->   
--      	                             |            |               |                      +----+              
--      	                             |            | Y    9        |
--      	                             |      vcount|------/---*    |                when MUX(vga_state = '0') - the SRAM memory port exclusively used for the VGA timing circuit to scan the video memory for the RGB video signals) . For reading the pixel content of the SRAM memory, no write operation is allowed.
--      	                             |            |          |    |                     MUX(vga_state = '1') - the SRAM memory port is used by the host FSM. For writing pixel data to the SRAM memory, indicating that a write operation is possible.
--      	                             +------------+          |    |  Y(8:0)              
--      	                                                     |    |   9                +---+                 
--                                                               *----+---/-->|     18     |    \                
--                                                                    | X(9:1)|-----/----->| 0   \               
--                                                                    *---/-->|            |    M |              +----------+
--                                                                    |   9                |    U |------/------>| D        |                18
--                       19                                           |     MEM_ADDR(18:1) |    X |     18       |        Q |----------------/-----------------> SRAM_ADDR
--    MEM_ADDR >---------/--------------------------------------------+---*---------/----->| 1   /               |          |
--                                                                    |   |        18      |    /^       +------>|> clk     |
--                                                                    |   |                +---+ |       |       |          |
--                                                                    |   |                      |       |   +-->| EN       |
--                                                                    |   |                      |       |   |   +----------+
--				               +-----------------------+	   		  |   |	  	           +---+ |       |   |
--                             |  Data Bus Interface   |              |   |       X(0)     |    \|       |   |
--                             |         and           |              *---+--------------->| 0   \       |   | 
--                   8         | Hardware Mouse Cursor |              |   |                |    M |      |   |   +----------+
--    MEM_IN >-------/-------->|                       |              |   |                |    U |------+---+-->| D        |                
--                             |                       |     VGA_R    |   |   MEM_ADDR(0)  |    X |      |   |   |        Q |----------------------------------> SRAM_UB_N
--                             |                       |--/-->        |   *--------------->| 1   /       |   |   |          |
--                   8         |                       |              |   |                |    /^       *---+---|> clk     |
--   MOUSE_X >-------/-------->|                       |     VGA_G    |   |                +---+ |       |   |   |          |
--                             |                       |--/-->        |   |                      |       |   *-->| EN       |
--                   8         |                       |              |   |                      |       |   |   +----------+
--   MOUSE_Y >-------/-------->|                       |     VGA_B    |   |                +---+ |       |   |
--                             |                       |--/-->        |   |      X(0)      |    \|       |   |
--                   16        |                       |              *---+-------------->o| 0   \       |   |
--   SRAM_DQ <-------/-------->|                       |                  |                |    M |      |   |   +----------+
--                             |                       |                  |                |    U |------+---+-->| D        |                
--                             |                       |                  |   MEM_ADDR(0)  |    X |      |   |   |        Q |----------------------------------> SRAM_LB_N
--                             |                       |                  *-------------->o| 1   /       |   |   |          |
--                             +-----------------------+                                   |    /^       *---+-->|> clk     |
--                                                                                         +---+ |       |   |   |          |
--                                                                                               |       |   *-->| EN       |
--                                                                                               |       |   |   +----------+
--                                                                                         +---+ |       |   |
--                                                                                         |    \|       |   |
--                                                                              '1' ------>| 0   \       |   |
--                                                                                         |    M |      |   |   +----------+
--                                                                                         |    U |------+---+-->| D        |                
--                                                                                         |    X |      |   |   |        Q |----------------------------------> SRAM_WE_N
--  MEM_WR >----------------------------------------------------------------------------->o| 1   /       |   |   |          |
--                                                                                         |    /^       *---+-->|> clk     |
--                                                                                         +---+ |       |   |   |          |
--																					             |       |   *-->| EN       |
--                                                                                               |       |   |   +----------+
--                                                                                               |       |   |
--                                                 +--------\             +----------+           |       |   |
--                                       hs1 ----->|         \            |          |           |       |   |                                                 
--                                                 |     AND  )o--------->| D      Q |-----------*-------+---*--------------------------------------------------> vga_state
--                                       vs1 ----->|         /            |          |                   |   
--                                                 +--------/             |          |                   |   
--                                                               *------->|> clk     |                   |                             
--                                                               |        |          |                   |                                     '0' -------------> SRAM_OE_N
--                                                               |        |          |                   |   
--                                                               |        +----------+                   |                                     '0' -------------> SRAM_CE_N
--                                                               |                                       |                                      
--                                       pclock -----------------*---------------------------------------*
--
--       Fig. 9.9  Functional block diagram of the video interface with external SRAM as the video memory. The Data Bus Interface and Hardware Mouse Cursor circuits are shown 
--                                                                                 in the figure below:
--
--  
--                  8          (upper) 8            +---+ 
--   MEM_IN >-------/-------*----------/-->|   16   |    \                                      |\   
--                          |  (lower) 8   |---/--->| 0   \              +----------+           | \  
--                          |   x"00 --/-->|        |    M |     16      |          |    16     |  \          16               16
--                          |  (upper) 8            |    U |-----/------>| D      Q |----/----->|   >---------/------>*<--------/-------> SRAM_DQ
--                          |   x"00 --/-->|   16   |    X |             |          |           |  /                  |
--                          |  (lower) 8   |---/--->| 1   /    *-------->|> clk     |           | /^                  |
--                          *----------/-->|        |    /^    |         |          |           |/ |                  |
--                                                  +---+ |    |   *---->| EN       |              |                  |
--                                                        |    |   |     +----------+              |                  |
--   MEM_ADDR(0) >----------------------------------------*    |   |                               |                  |
--                                                             |   |                               |                  |
--     pclock >-----------------------*------------------------*   |                               |                  |
--                                    |                            |                               |                  |
--                                    |          +--------\        |                               |                  |
--    MEM_WR >------------------------+--------->|         \       |                               |                  / 16
--                                    |          |     AND  )------*-------------------------------*                  |
-- vga_state >----------------*-------+--------->|         /                                                          |
--                            |       |          +--------/                                                           |
--                            |       |                                                                               |
--                            |       |                                                                               |
--        x1 >----------------+-------+-----------------------------------*                                           |
--                            |       |                                   |                                           |
--                            |       |                                   |                                           |
--                            |       |                                   | +---+  SRAM_DQ(15:8)                      |
--                            |       |                                   v/    |        8                     /|     |
--                            |       |                                   /   0 |<-------/-------|            / |     |
--                            |       |                             8    | M    |                |    16     /  |     |
--                            |       |                      *------/----| U    |  SRAM_DQ(7:0)  |<---/-----<   |<----*
--                            |       |                      |           | X    |        8       |           \  |
--                            |       |                      |            \   1 |<-------/-------|            \ |
--                            |       |                      |             \    |                              \|
--                            |       |                      |              +---+
--                            |       |                      |                                                                      
--                            |       |                      |       +----------+     Q(7:0)        Q(7:5)                          
--                            |       |                      |       |          |       8             3     +--------\               +-------+
--                            |       |                      *------>| D      Q |-------/--------*----/---->|         \              |       |            
--                            |       |                              |          |                |          |     XOR  )-----/------>|       |-----/------> VGA_R
--                            |       *----------------------------->|> clk     |          *-----+--------->|         /              |       |             
--                            |                                      |          |          |     |          +--------/               |       |             
--                            *------------------------------------>o| EN       |          |     |                                   |       |             
--                                                                   +----------+          |     | Q(4:2)                            |       |             
--                               +---------------+                                         |     |    3     +--------\               |       |             
--                               |   Cursor      |                                         |     *----/---->|         \              |       |            
--                               |  Position     |                                         |     |          |     XOR  )-----/------>| Reg   |-----/------> VGA_G
--                     10        | Comparators   |              +----+                     *-----+--------->|         /              |       |             
--        X >-----------/------->|               |     c1       | /\ | cursor              |     |          +--------/               |       |             
--                      9        |               |------------->|/__\|---------------------*     |                                   |       |             
--        Y >-----------/------->|               |              +----+                     |     | Q(1:0)                            |       |             
--			                     |               |                                         |     |    2     +--------\               |       |             
--  mouse_x >-----------/------->|               |                                         |     *----/---->|         \              |       |          
--						10		 |               |                                         |                |     XOR  )-----/------>|       |-----/------> VGA_B
--	mouse_y >-----------/------->|				 |                                         *--------------->|         /              |       |
--						10		 |               |                                                          +--------/               +-------+
--								 +---------------+ 
--								 
--    Fig.9.10  The second half of the video interface with bidirectional bus interface to SRAM_DQ and RGB generation with hardware mouse cursor generation using comparators.                         
--
-- 9.2.1. SRAM INTERFACE 
-- 
-- Fig. 9.9 and 9.10 show the functional block diagrams of the video interface with SRAM as the video memory and with hardware mouse cursor support. First, the dual-port operations must be restricted due 
-- to the limitation imposed by the fact the SRAM only has one bidirectional data bus. Obviously, the read-only port and the write-only port cannot be working at the same time. The read-only port is used 
-- by the VGA timing circuit to constantly retrieve data from the SRAM and put them on screen. This is a real-time task, because, while in the viewable region, a missing pixel will cause a temporary visible 
-- glitch. The priority is obviously to the read-only port. The design will allow the write-only port to operate only during "VGA_VS" = '0' or "VGA_HS" = '0'. We have learned in Chapter 6 that these two 
-- periods are when the timing circuit will not access the video memory. A signal called "vga_state" = "vs1" nand "hs1" was created for internal uses as well as giving the host FSM a conditition in which 
-- a write operation is allowed. Signals "vs1" and "hs1" are the originally version of "VGA_VS" and "VGA_HS" before the three-cycle delays. "vga_state" = '0' means that no write operation is allowed; and
-- "vga_state" = '1' indicates that a write operation is possible. Internally, when "vga_state" = '0', the timing circuit has access to all the SRAM's signals and when "vga_state" = '1', all SRAM signals 
-- goes to the memory interface for the host FSM. The four multiplexers in Figure 9.9 are responsible for this context switching function.
--
-- The SRAM chip has five control signals, all active low and thus the "_N" suffixes. The output enable "SRAM_OE_N" and chip enable "SRAM_CE_N" are both forced to '0' to always enable them. The upper byte control:
-- "SRAM_UB_N", and lower byte control: "SRAM_LB_N" are from the LSb of the memory address. The SRAM has a 16-bit data bus but we will access only 8-bit at a time. These signals are used to indicate which byte 
-- we wish to access. From Fig. 9.9, we see that the VGA timing circuit produces 10-bit "X" and a 9-bit "Y". Also, the "MEM_ADDR" from the host FSM has 19-bit. However, only the 18 MSBs are sent to "SRAM_ADDR". The 
-- LSb, either "X(0)" or "MEM_ADDR(x)", is used for the generation of "SRAM_UB_N" and "SRAM_LB_N". In this case when "X(0)" = '0' or "MEM_ADDR" = '0' the upper byte is accessed and when "X(0)" = '1' or "MEM_ADDR(0)"
-- ='1' the lower byte is accessed. The write enable "SRAM_WE_N" is activated only when the host FSM is allowed to write to the memory or when "vga_state" = '1'. Also, "MEM_WR" is inverted before sending out as 
-- "SRAM_WE_N" because its definition is reversed. When "vga_state" = '0', "SRAM_WE_N" is forced to '1' for read-only operations.
--
-- Effectively, the asynchronous SRAM chip will be operated as a syncrhonous RAM. This is accomplished by inserting registers at the memory address, data and control buses. From Fig. 9.9, we see that all SRAM 
-- signals, except for "SRAM_DQ" are registered. In Figure 9.10, we see the registers are added for either direction of "SRAM_DQ". Therefore, two pixel clock cycles of delays were added to the SRAM operations. The 
-- "VGA_HS" and "VGA_VS" are both delayed for three pixel clock cycles. The signal "blank" is delayed for two cycles. The LSb of "X" is also delayed for one cycle as: "X1". The signal "X1" will be used to select 
-- the upper or lower byte from the SRAM data bus, as shown in Fig. 9.10.
--
-- The handling of the bidirectional "SRAM_DQ" is illustrated in Figure 9.10. The 8-bit "MEM_IN" is placed at the upper byte when "MEM_ADDR(0)" = '0' and at the lower byte when "MEM_ADDR(0)" = '1'. The assignments 
-- are consistent with the definitions for "SRAM_UB_N" and "SRAM_LB_N" shown earlier. The tri-state buffer is turned on only when both "vga_state" = '1' and "MEM_WR" = '1'. By design, "vga_state" = '1' is when the 
-- write only port have access to the actual SRAM. At which time, the "SRAM_DQ" is working in the direction of going from the video interface to the SRAM. When "vga_state" = '0', the timing circuit has access to the
-- SRAM. The "SRAM_DQ" is working in the direction of coming from the SRAM to the video interface. When "vga_state" = '0', the 16-bit data is multiplexed using using "X1" and is loaded to register: 'Q'. The 8-bit 
-- 'Q' is the color information for the 8-bit color depth. Here, we follow the convention by assigning "Q(7 downto 5)" to red, "Q(4 dwonto 2)" to green and "Q(1 downto 0)" to blue. Before 'Q' is assigned to the RGB
-- signals it is XORed with signal called cursor. The generation of the signal "cursor" will be introduced in the next section.
--
-- 9.2.2. HARDWARE MOUSE CURSOR 
-- 
-- The figure below (Fig. 9.13) shows the generation of a mouse cursor on screen. Instead of the often used slanted arrow, or a mouse pointer, this design opts for a crosshair mouse cursor due to its simplicity in 
-- hardware realization. The cursor will be superimposed on the pixels that it supposed to be positioned upon. The same technique we have seen in the VGA interface screen test circuit, in Section 6.1.5, (Fig. 6.11), 
-- will be used here. Essentially, "mouse_x" is compared to "X" and "mouse_y" is compared to "Y" to determine if the cursor is to be displayed at that moment for that pixel, overlaying/inverting pixel values for that 
-- pixel position. Since a crosshair cursor will be formed, "X" and "Y" are checked against ranges betweeen "mouse_x"-5 to "mouse_x"+5, and between "mouse_y"-5 to "mouse_y"+5, respectively. In digital designs, this is
-- acccomplished by comparators and "AND" and "OR" gates. Using VHDL, we may describe hardware as:
--
--   if(((mouse_y = y) and (x >= to_integer(mouse_x) - 5) and (x <= mouse_x + 5)) or ((mouse_x = x) and (y >= to_integer(mouse_y) - 5) and (y <= mouse_y + 5)) then 
--      c1 <= '1'; 
--   else
--      c1 <= '0';
--   end if;
--                    
--          X= 0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                          colors:            
--        Y=0|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |bk| black   
--          1|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |bl| blue    
--          2|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |gr| green   
--          3|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |tq| turquois
--          4|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |rd| red     
--          6|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |pr| purple  
--          7|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |yl| yellow  
--          8|  |  |  |bl|bl|bl|bl|bl|gr|bl|bl|bl|bl|bl|  |  |                                         +--+         
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |wh| white   
--          9|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--                                       |gy| gray
--         10|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |                                         +--+ 
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--         11|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--         12|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--         13|  |  |  |  |  |  |  |  |bl|  |  |  |  |  |  |  |
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--         14|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--         15|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
--           +--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--+--
--                               
--          Fig. 9.13. The generation of the cursor mouse
--
-- The complete listing of "vga_SRAM.vhd" is as follows:
--
--  (vga_sram.vhd)
--   ...
--   .....
--   ...
--
-- In this case, "mouse_X" and "mouse_Y" are both 10-bit unsigned numbers, while "X" is a 10-bit unsigned number but "Y" is a 9-bit unsigned number. However, the comparisons between "mouse_Y" and "Y" can be 
-- performed correctly withouth adjusting the data width. The issue is when "mouse_x" < 5 or "mouse_y" < 5. Because "mouse_x" is a 10-bit unsigned number and when, say, "mouse_x" = 4, the result of "mouse_X" - 5
-- or 4 - 5 = "0000000100" - "0000000101" = "1111111111". Since "mouse_X" is defined as a 10-bit unsigned number, this result is interpreted as an unsigned number or "1111111111" = x"3FF" = +1023, instead of -1.
-- The comparisong result will be incorrect. Therefore, "mouse_X" - 5 and "mouse_Y" - 5 must be converted to integer for the correct comparisons.
-- 
-- Essentially, the Boolean relations are realized using comparators and "AND" and "OR" gates. Signal "cursor" is the one pixel clock cycle delayed version of "c1". To overlay the cursor on top of the existing
-- fractal images, Boolean XOR function is used. We may recall that: A xor 0 = A,  and A xor 1 = not(A). Therefore, when "cursor" = 0 or no cursor, the image on screen displays normally. When "cursor" = '1' or 
-- with cursor, the particular pixel of the image is inverted. For example, if one of the pixels is under the cursor is x"FC" = "1111 1100" or yellow with full strength for both red and green, the color of the 
-- pixel is now inverted: "1111 1100" XOR "1111 1111" = "0000 0011" or blue with full strength. This method allows the cursor to move across the screen and not obscure the underlying image.
--
-- 9.2.3. VIDEO MEMORY CONSTRUCTED FROM TWO VIDEO RAMS 
-- 
-- The "VGA_SRAM" in previous section applicable to DE1 and DE2-115 boards. The DE1-SoC board does not have the similar external SRAM chip for its FPGA side. The DE1-SoC's Cyclone V FPGA has 4'065'280 internal 
-- memory bits. However, this still not enough to support a 640 x 480 VGA full resolution with 8-bit color depth if we use the previous memory allocation method. So far, the video memory for 640 x 480 resolution 
-- has been realized as a memory with 1024 x 512 words or memory locations, each with 8-bit color data. The memory requirement is: 2^19 x 8 = 2^22 or 4M bits. However, as shown in Fig. 9.15, we may construct video 
-- memory from two small Video RAMs: a 256K (512 x 512) x 8 RAM and a 64K (512 x 128) x 8 RAM. First, we may easily see that 640 = 512 + 128. Therefore, Video Memory 1 will cover "X" = 0 to 511 and Video Memory 2
-- for "X" = 512 to 639. The "X", in digital design, is represented by a 10-bit unsigned number. Therefore, the Video Memory 1 will use the last 9-bit of "X" as its address and Video Memory 2 will use the last 
-- 7-bits of "X" as its address. Of course, when "X(9)" = '0', we are working with Video Memory 1; and when "X(9 downto 7)" = "100" Video Memory 2 is accessed. The total memory requirement is: (512 x 512 * 8) + 
-- + (512 x 128 x 8) = 2'621'440 bits. The DE1-SoC's Cyclone V FPGA has sufficient internal memory for such a design. 
-- 
--                
--                   X= 0                   . . .                      511 512 . . . 639
--                     +--------------------------------------------------+-------------+         
--                  Y=0|                                                  |             |
--                     +--------------------------------------------------+-------------+         
--                    1|                                                  |             |
--                     +--------------------------------------------------+-------------+
--                   . |                                                  |             |
--                     |                                                  |             |
--                  .. |                                                  |             |
--                     |                   Video Memory 1                 |    Video    |
--                 ... |                                                  |   Memory 2  |
--                     |                     512 x 512                    |             |
--                     |                                                  |  512 x 128  |
--                     |                                                  |             |
--                     |                                                  |             |
--                     |                                                  |             |
--                     |                                                  |             |
--                     |                                                  |             |
--                     |                                                  |             |
--                     |                                                  |             |
--                 ... |                                                  |             |
--                     |                                                  |             |
--                  .. |                                                  |             |
--                     |                                                  |             |
--                   . |                                                  |             |
--                     +--------------------------------------------------+-------------+
--                  479|                                                  |             |
--                     +--------------------------------------------------+-------------+
--                     |                                                  |             |
--                     |                                                  |             |
--                  511|                                                  |             |
--                     +--------------------------------------------------+-------------+
--                                         
--        Fig. 9.15. A 512 x 640 video memory constructed from a 512 x 512 and a 512 x 128 video memory.
--
--
--    
--   PCLOCK <--------------------*--------------------------------------------------------------------------------------------------------------------------------> VGA_PCLK
--                               |                                                                                                       
--                               |     (TIMING_CIRCUIT_proc)                         +----+                       +----+                      +----+
--               (vga_pll.qip)   |       +------------+  hs1                         | /\ |    hs2                | /\ |  hs3                 | /\ |           
--                   +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|--------------------->|/__\|--------------> VGA_HS      
--    CLOCK >------->|      |    |pclock |            |                              +----+                       +----+                      +----+
--                   | PLL  |----*------>|   Timing   |                              +----+                       +----+                      +----+
--    RESET >----*-->|      |    |       |  Circuit   |  vs1                         | /\ |    vs2                | /\ |  vs3                 | /\ |
--               |   +------+    |       |            |----------------------------->|/__\|---------------------->|/__\|--------------------->|/__\|--------------> VGA_VS
--               |      |        |       |            |                              +----+                       +----+                      +----+
--               *------|--------+------>|            |                              +----+                       +----+                   
--                      |        |       |            |  b1                          | /\ |    b2                 | /\ |                 
--                      |        |       |            |----------------------------->|/__\|---------------------->|/__\|------------------------------------------> VGA_BLANK
--                      |        |       |            |                              +----+                       +----+
--      	            |        |       |            |                                                                                                                                  
--      	            |        |       |            | X   10                                                                                     Q(7:0)        Q(7:5)                          
--      	            |        |       |      hcount|------/--------*                                                                              8             3     +--------\               
--      	            |        |       |            |               |                                                                      *-------/--------*----/---->|         \              
--      	            |        |       |            | Y    9        |                                                                      |                |          |     XOR  )-----/------> VGA_R
--      	            |        |       |      vcount|------/---*    |                 +----------------------+                             |          *-----+--------->|         /              
--      	            |        |       |            |          |    |                 |    Video_RAM_256K    |                             |          |     |          +--------/               
--      	            |        |       +------------+          |    | Y(8:0)          |                      |                             |          |     |                                   
--      	            |        |                    9 Y(8:0)   |    |   9             |                      |                             |          |     | Q(4:2)                            
--                      |        |           *--------/----------*----+---/--->|   18   |                      |                             |          |     |    3     +--------\               
--                      |        |           |                        | X(8:0) |---/--->| rdaddress            | Q1                          |          |     *----/---->|         \              
--               mclock |        |           |     *-------/----------*---/--->|        |                    q |----*                        |          |     |          |     XOR  )-----/------> VGA_G
--               *------*        |           |     |       7  X(6:0)      9             |                      |    |                        |    *-----*-----+--------->|         /              
--               |               |           |     |                                    |                      |    |                        |    |     |     |          +--------/               
--               |               *-----------|-----+----------------------------------->| rdclock              |    |                        |    |     |     |                             
--               |               |           |     |    MEM_ADDR(18:10) & MEM_ADDR(8:0) |                      |    |                        |    |     |     | Q(1:0)                            
--  MEM_ADDR >---+---/-----------+-----*-----|-----+------*--------------------/------->| wraddress            |    |                        |    |     |     |    2     +--------\               
--               |  19           |     |     |     |      |                   18        |                      |    |                        |    |     |     *----/---->|         \              
--               |               |     |     |     |      |                             |                      |    |                        |    |     |                |     XOR  )-----/------> VGA_B
--    MEM_IN >---+---/-----*-----+-----+-----+-----+------+--------------------/------->| wrdata               |    |                        |    |     *--------------->|         /              
--               |   8     |     |     |     |     |      |                    8        |                      |    |                        |    |                      +--------/               
--               |         |     |     |     |     |      |       +--------\      *---->| wrclock              |    |                        |    |
--    MEM_WR >---+---*-----+-----+-----+-----+-----+------+------>|         \     |     |                      |    |                        |    *-------------------*
--               |   |     |     |     |     |     |      |       |     AND  )----+---->| wren                 |    |       +---+            |                        |
--               |   |     |     |     |     |     |      *----->o|         /     |     |                      |    |       |    \           *-----------------*      |                            
--               |   |     |     |     |     |     | MEM_ADDR(9)  +--------/      |     +----------------------+    *---/-->| 0   \                            |      |                            
--               v   |     |     |     |     |     |                              |                                     8   |    M |        +----------+       |      |                            
--  MCLOCK <-*---*---+-----+-----+-----+-----+-----+------------------------------*                                         |    U |------->| D        | Q     |      |                            
--           |       |     |     |     |     |     |                                    +----------------------+            |    X |        |        Q |---/---*      |                                    
--           |       |     |     |     |     |     |                                    |    Video_RAM_64K     |    *---/-->| 1   /         |          |   8          |                            
--           |       |     |     |     |     |     |                                    |                      |    |   8   |    /^    *--->|> clk     |              |                            
--           |       |     |     |     |     |     |        9 Y(8:0)                    |                      |    |       +---+ |    |    |          |              |                            
--           |       |     |     |     |     *-----+--------/-------->|                 |                      |    |             |    |    |          |              |         +----+             
--           |       |     |     |     |           |                  |---------------->| rdaddress            |    |             |    |    +----------+              |  cursor | /\ |             
--           |       |     |     |     |           *--------/-------->|                 |                    q |----*             |    |                              *---------|/__\|<-------------*
--           |       |     |     |     |           |        7 X(6:0)                    |                      | Q2               |    |                                        +----+              |
--           |       |     |     |     |           |                                    |                      |                  |    |                                                            |
--           |  *----+-----+-----*-----+-----------+----------------------------------->| rdclock              |                  |    |                                                            |
--           |  |    |     |           |           |   MEM_ADDR(18:10) & MEM_ADDR(6:0)  |                      |                  |    |                                  +---------------+         |
--           |  |    |     |           *-----------+------------------------/---------->| wraddress            |                  |    |                                  |   Cursor      |         |
--           |  |    |     |           |           |                       16           |                      |                  |    |                                  |  Position     |         |
--           |  |    |     |           |           |                                    |                      |                  |    |                        10        | Comparators   |         |
--           |  |    |     *-----------+-----------+-------------------------/--------->| wrdata               |                  |    |              X >--------/------->|               |     c1  |
--           |  |    |                 |           |         +-------\       8          |                      |                  |    |                         9        |               |---------*
--           |  |    *-----------------+-----------+-------->|        \            *--->| wrclock              |                  |    |              Y >--------/------->|               |        
--           |  |                      |           |         |         \           |    |                      |                  |    |        		                  |               |        
--           |  |          MEM_ADDR(9) *-----------+-------->|     AND  )----------+--->| wren                 |                  |    |        mouse_x >--------/------->|               |        
--           |  |          MEM_ADDR(8) *-----------+------->o|         /           |    |                      |                  |    |        			    10 	      |               |        
--           |  |          MEM_ADDR(7) *-----------+------->o|        /            |    +----------------------+                  |    |        mouse_y >--------/------->|				  |        
--           |  |          -----------             |         +-------/   +----+    |                                              |    |        			    10		  |               |        
--           |  |          MEM_ADDR(9:7) = "100"   |                     | /\ | x9 |                                              |    |        				          +---------------+ 
--           |  |                                  *-------------------->|/__\|----+----------------------------------------------*    | 
--           |  |                                        X(9)            +----+    |                                                   | 
--           *--+------------------------------------------------------------------*                                                   | 
--              |                                                                                                                      | 
--              *----------------------------------------------------------------------------------------------------------------------*
--
--                                              Fig. 9.16 Functional block diagram of "VGA_mem_full" with video memory constructed from two video RAMs.
--
--
-- In practice, both video RAMs are created as "RAM: 2-PORT" with one read and one write port. The "rdaddress" of Video Memory 1, or "Video_RAM_256K" , is formed by "Y & X(8 downto 0)" and the "rdaddress" for 
-- Video Memory 2, or "Video_RAM_64K", is "Y & X(6 downto 0)". The "MEM_ADDR" is constructed similarly, such that the "wraddress" for Video Memory 1 is "MEM_ADDR(18 downto 10) & MEM_ADDR(8 downto 0)". The 
-- "wraddress" for video memory 2 is "MEM_ADDR(18 downto 10) & MEM_ADDR(6 downto 0)". The "wren" signal to video memory 1 is activated only when "MEM_ADDR(9)" = '0'. The "wren" signal to video memory 2 is 
-- activated only when "MEM_ADDR(9 downto 7) = "100". Both video RAMs are configured so they don't have registered outputs. Therefore, we need to delay "X(9)" only for one clock cycle to "X9" and use it to 
-- multiplex the video RAM outputs. After the 8-bit. After the 8-bit "Q" is obtained, the generations of the mouse "cursor" signal and VGA RGB signals are the same as in the previous design.
--   
-- (vga_mem_full.vhd)
--   ...
--   .....
--   ...
--
-- 9.3. MANDELBROT SET
-- 
-- Mandelbrot set was discovered by Benoit Mandelbrot in the 1980's. It is generated by examining the iteration of the complex quadratic polynomial for its value of convergence. The basic operation is an iterative 
-- equation: 
--  
--   z_{n+1} = (z_{n})^2 + c,             (9.1)
--
-- where 'z_{n}' and 'c' are complex numbers. To visualize the Mandlebrot set, we use the video screen's 'X' as the real part and 'Y' as the imaginary part of the complex numbers. Therefore, each pixel on the screen  
-- represents a 'c' in (9.1). For each 'c', we will start with z_{0} = 0 and proceed to generate a series of z_{n}'s. If the series does not continue to grow into infinity, the 'c' is in the Mandelbrot set. In 
-- theory, such test requires the generation of infinite numbers of z_{n}'s and so, in practice, a maximum number of iterations is set for the test. Since the design presented here uses an 8-bit color depth, 
-- naturally, a loop count limit of 256 is imposed. A convergence test is performed at each iteration. If the pre-defined limit or the threshold is exceeded, then the computation stops for the current "c". The color 
-- of the pixel representing "c" is decided by the number of iterations before the limit is reached. If the computation exits at loop count limit of 256, the color is 0. 
--
-- Mandelbrot set produces the iconic fractal image when we visualize the set on a two-dimensional screen. In this example, we assigned the 8-bit color as: rrrgggbb. One may play with the color assignment and drive 
-- give different color effects, but not different shape of the images. Since Mandelbrot set generates a fractal image, we may "zoom" in to see more details and the shape will remain "similar". This is the so-called 
-- "self-similarity" property. 
--
-- 9.3.1. MANDELBROT CALCULATIONS 
--
-- Let us now take at the high-level pseudo-codes that summarizes the description of the Mandelbrote set above. Since complex number arithmetic circuit is not directly used, it will be emulated with piecewise 
-- multiplications, additions and subtractions such that: (a + i*b)^2 = (a^2 - b^2) + 2*i*a*b. In the following discussions, "scale" represents the zoom factor. "Scale" is initialized to 0.01 and will be divided by 
-- two each time we zoom in, and is multiplied by two when zoom out. The numbers "cx" and "cy" represents the center of the image in the Mandelbrot's coordinates. This is converted to the on-screen coordinates and 
-- is scaled to the current zoom factor. The inner loop will go through either 256 iterations or exit when the "limit" has been reached, whichever comes first. When exiting the inner loop, the loop count or "lp" is 
-- used as the color for that particular pixel (x,y). We then move to the next pixel and perform the calculations again. The calculations are completed when all the pixels on screen has been dealt with. At which 
-- point, the FSM will simply wait for the mouse button activity for the zoom in (left button) and zoom out (right button) commands. When a zoom command is received, the new set of "cx" and "cy" is calculated 
-- using the currrent "mouse_x" and "mouse_y" as the new center point for the fractal image. So, "cx" and "cy" are not reseted to 0 after each time a new position is selected with the mouse and the screen is refreshed, 
-- these (new calculated) values are retained and updated through the cycles.
--
--    max_iteration = 256
--    scale = 0.01
--    cx = 0 
--    cy = 0
--    Mandelbrot_drawing: 
--    For each pixel(x, y) on the screen, do:         // "x" (pixel's) horizontal position in the screen's coordinate system: value 0 to 639; 
--    {                                               // "y" (pixel's) vertical position in the screen's coordinate system: value 0 to 479; 
--       mx = cx + (x - screen_width/2) * scale        // "cx" represents the horizontal position of the center of the image, in the Mandelbrot coordinate system : value -320 to 319; This value updates if there is a mouse cursor position is changed and isssued a "zoom" command. 
--       my = cy + (screen_height/2 - 1 - y) * scale   // "cy" represents the vertical position of the center of the image, in the Mandelbrot coordinate system : value -240 to 239; This value updates if there is a mouse cursor position is changed and isssued a "zoom" command. 
--       ack =  0
--       lp = 0
--       a = mx 
--       b = my 
--       while((a*a + b*b) > limit AND lp < max_iteration)
--       {
--          a = a*a - b*b + mx   -- (or a = a^2 - b^2 + mx)
--          b = 2*a*b + my       -- (or b = 2*a*b + my)
--          lp = lp + 1
--       } 
--       plot(x,y) with lp 
--    }
--    If(zin = 1 or zout = 1) then 
--    {
--       cx = cx + (mouse_x - screen_width/2) * scale 
--       cy = cy + (screen_height/2 - 1 - mouse_y) * scale 
--       if(zin = 1) then  scale = scale / 2
--       if(zout = 1) then scale = scale * 2 
--       ack = 1 
--       goto Mandelbrot_drawing 
--    }
--
-- The VGA screen coordinates, 'X' and 'Y', start at (0, 0) on the upper left corner and end at (639, 479) at the lower right corner. The Mandelbrot set uses a complex plane coordinate where the X represents the 
-- real part and the Y represents the imaginary part of a complex number. The (0, 0) of such coordinate is at the center, as shown in Figure 9.18. The translations between the two coordinates may be described as:
--
--     Complex_x = X - screen_width/2
--     Complex_y = (screen_height/2 - 1) - Y 
-- 
--         X= 0             . . .          320           . . .              639
--           +------------------------------+---------------------------------+ 
--        Y=0|                              |(0,239)                          |
--           |                              |                                 | 
--          1|                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--         . |                              |                                 |
--         . |                              |                                 |
--         . |                              |                                 |
--         . |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |(-320,0)                      |(0,0)                     (319,0)|
--       239 +------------------------------+---------------------------------+
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--           |                              |                                 |
--        479|                              |(0,-240)                         |
--           +------------------------------+---------------------------------+
--       
--      Fig.9.18. Translating complex plane coordinates to the VGA screen coordinates.
--
--  9.3.2. ZOOM FUNCTIONS
--
-- The PS/2 mouse is used in the Mandelbrot system as the pointing device to facilitate the zoom functions. The mouse cursor indicates the new center of the image and the left and right buttons issue the "zoom in" 
-- and "zoom out" commands, respectively. The mouse cursor position can be easily obtained from "mouse_x" and "mouse_y". However, for "zoom in" and "zoom out" we need to watch for the "rising edges" of the of the 
-- left and right button signals. This is similar to the sequence detector design problem we have seen in Chapter 4. When the left button is pressed, "left_button" = "lb" goes from '0' to '1' and the "zoom in" 
-- command is initiated. However, we cannot rely on just checking for "lb" = '1' since user may still hold the left button when the new fractall image has been drawn and the left button signal is checked again. We 
-- must wait untill the left button is released and being pressed the second time to commit another "zoom in" command. This behaviour is consistent with our experience of "clicking" the mouse button. 
--
-- The complication here is that we need to monitor two buttons at the same time. Figure 9.19 shows the flowchart of the FSM "mouse_zoom" where the activities are on both "lb" and "rb" are monitored simultaenously.
-- In previous examples, we used two states to detect the rising edge of a "slow_clock" or "move_clock": first to make sure the signal is '0' and then to detect when it is becoming '1'. Here, a different method is  
-- used: the "lb" and "Rb" are shifted into two 2-bit shift registers (or FIFO): "lb_buf" and "rb_buf", respectively. Then, we simply check for the pattern "01" of the shift register to detect the rising edge. 
-- Since the FSM "mouse_zoom" runs on the main 50 [MHz] clock, the two states for shift register operation and checking will take only 40 [ns] to complete. The LSb in the 2-bit shift register represents the current 
-- "lb" or "rb" and the MSb is the "lb" or "rb" 40 [ns] ago. For the other three possible values: "00" means "lb" or "rb" remains at '0', "11" means stays at '1' amd "10" indicate a falling edge. As we have seen  
-- earlier, the mouse report the data only about 100 times a second. This technique is fast enough to not miss the rising edge of "lb" or "rb".
--
--                           . . .                       
--                         .       .      
--                        .  RESET  .     
--                         .       .      
--                           . . .        
--                             |          
--                             |
--                             |                         
--                             v                         
--                   +--------------------+         
--                   |     zin <= '0';    |         
--                   |    zout <= '0';    |         
--                   |   lb_buf <= "00";  |               
--	                 |   rb_buf <= "00";  |                
--                   +--------------------+         
--                             |
--                             |   
--	        *----------------->*<----------------------------------------------------------------------*
--          |                  |                                                                       |
--          |                  |                                                                       |
--          |                  v                                                                       |
--          |      +----------------------------+                                                      |
--          |      |  lb_buf <= lb_buf(0) & lb  |                                                      |
--          |      |  rb_buf <= rb_buf(0) & rb  |                                                      |
--          |      +----------------------------+                                                      |
--          |                   |                                                                      |
--          |                   |                                                                      |
--          |                   v                                                                      |
--          |         -------------------      yes      +--------------+                               |
--          |        /  lb_buf = "01" ?  \------------->|  zin <= '1'; |-------------*                 |
--          |        \                   /              +--------------+             |                 |
--          |         -------------------                                            |                 |
--          |                   |                                                    |                 |
--          |                   | no                                                 |                 |
--          |                   v                                                    |                 |
--          |    no    -------------------      yes     +--------------+             v                 |
--          *---------/  lb_buf = "01" ?  \------------>| zout <= '1'; |------------>*                 |
--                    \                   /             +--------------+             |                 |
--                     -------------------                                           v                 |
--                                                                *----------------->*                 |
--                                                                |                  |                 |
--                                                                |                  v                 |
--                                                                |  no     -------------------        |
--                                                                *--------/     ack = '1' ?   \       |
--                                                                         \                   /       |
--                                                                          -------------------        |
--                                                                                   |                 |
--                                                                                   | yes             |
--                                                                                   |                 |
--                                                                                   v                 |
--                                                                           +----------------+        |
--                                                                           |   zin <= '0';  |--------*
--                                                                           |  zout <= '0';  |
--                                                                           +----------------+
--                                                                          
--                                  Fig. 9.19 Flowchart of "mouse_zoom" 
--                         
--                         
-- Once the rising edge is detected, "zin" or "zout" is set to '1'. At this point the FSM "mouse_zoom" will wait until the FSM "Mandelbrot" completes the drawing of the new fractal image. This will be                      
-- indicated by "ack" = '1'. The FSM "mouse_zoom" will then resume its shift and check routine. This handshaking protocol is necessary since FSM "Mandelbrot" will not be checking the signals "zin" and "zout"
-- while it is drawing the fractal image. Following is the VHDL description of "mouse_zoom". 
--
-- (mouse_zoom.vhd)
--
-- MOUSE_ZOOM: PROCESS(clock, reset) 
-- --
-- BEGIN 
--    IF(RESET = '0') THEN 
--       zin <= '0';
--       zout <= '0';
--       lb_buf <= "00";
--       rb_buf <= "00";
--       ZSV <= z01;
--    ELSIF(RISING_EDGE(CLOCK)) THEN 
--       CASE ZSV IS 
--          WHEN z01 => 
--             lb_buf <= lb_buf(0) & lb;
--             rb_buf <= rb_buf(0) & rb; 
--             ZSV <= z02;
--          WHEN z02 =>
--             If(lb_buf = "01") Then 
--                zin <= '1';
--                ZSV <= z03; 
--             ElsIf(rb_buf = "01") Then 
--                zout <= '1';
--                ZSV <= z03;
--             Else 
--                ZSV <= z01; 
--             End If;
--          WHEN z03 => 
--             If(ack = '1') Then 
--               zin <= '0';
--               zout <= '0'; 
--               ZSV <= z01;
--             End If; 
--          WHEN others =>     
--             ZSV <= z01;
--       END CASE;
--    END IF;
-- END PROCESS:
--
--
-- 9.3.3. FIXED-POINT ARITHMETIC 
--
-- As mentioned earlier, Mandelbrot set uses complex numbers. The complex number arithmetic operations will be carried out piecewise such as: (a + ib)^2 = (a^2 - b^2) + 2*i*a*b. Besides dealing with complex,
-- numbers, we need to accommodate fractions during computations, i.e., the "scale" = 0.01 during initialization. As before, we will use the integer arithmetic to emulate the real number arithmetic via a technique 
-- called fixed-point arithmetic. The idea is to imagine that the radix point is located in a fixed bit position. In this design example, we assume that a 32-bit signed number is actually composed of 16-bit 
-- integer and a 16-bit fraction, i.e. the binary point is between bit 16 and bit 15. Mathematically, 
--
--    A = a * 2^16,      (9.2)
--
-- where "a" is a real number with 16-bit ingeger and 16-fraction and "A" is its actual representation in a 32-bit signed number. Addition or subtraction of such fixed point numbers will not alter the fixed-point 
-- assumption. Multiplication of a fixed-point number and an integer, signed or unsigned number is also fine. However, the multiplication of two fixed-point numbers will produce a product that violates the fixed- 
-- point assumptions: 
--
--    square = A * A = a * 2^16 * a * 2^16 = a^2 * 2^32,        (9.3)
--
-- Figure 9.20 illustrates the details of such multiplication. There are several possible alternatives to deal with such issue. First, if possible, we may simply use "square" = a^2 knowing that "square" has 32-bit 
-- integer and 32-bit fraction. This will not work here since we need to assign "square" back to "a" and repeat the processs for up to 256 times. The second method is to pre-scale the numbers by discarding the 
-- last eight bits of 'a' with an arithmetic right shift for 8-bit, such that the product will have 48-bit integer and 16-bit fraction. Then, the 32 MSbs are discarded so we can go back to the same 16-bit integer 
-- and 16-bit fraction format. The third method is post-normalization. The multiplication is carried out as shown in Fig. (9.20), and thus a temporary product of 32-bit integer and 32-bit fraction is generated.
-- We then assign "tmp(47 downto 16) to 'a'. From Fig. 9.20, we see that this 32-bit portion is consistent with the previous fixed-point number format. In VHDL we may describe this as: 
--
--    tmp <= a * a;
--    a <= tmp(47 downto 16); 
--
-- or directly, 
--
--    a <= resize(shift_right((a * a), 16), 32);  
--
--
--        
--                                                              +---------------+ +---------------+
--                                                              | AI = a(31:16) | | AF = a(31:16) |
--                                                              +---------------+ +---------------+
--                                                          *   +---------------+ +---------------+
--                                                              | AI = a(31:16) | | AF = a(31:16) |
--                                                              +---------------+ +---------------+
--                                                   ---------------------------------------------------------
--                                                              +---------------------------------+
--                                                              |           AF   *   AF           |
--                         +                                    +---------------------------------+
--                                             +---------------------------------+
--                                             |           AF   *   AI           |
--                         +                   +---------------------------------+
--                                             +---------------------------------+
--                                             |           AI   *   AF           |
--                         +                   +---------------------------------+
--                            +---------------------------------+
--                            |           AF   *   AF           |
--              =             +---------------------------------+
--                -------------------------------------------------------------------------------------------------------------
--                            +---------------+ +---------------+ +---------------+ +---------------+
--                            |   tmp(63:48)  | |   tmp(47:32)  | |   tmp(31:16)  | |   tmp(15:0)   |
--                            +---------------+ +---------------+ +---------------+ +---------------+
--
--        Fig. 9.20. Multiplication of two 16-bit integer and 16-bit fraction fixed-point numbers.
--
--
-- The "a * a" is first "shift_right" for 16-bit. Since "a" is defined as a 32-bit signed number, "a * a" is a 64-bit signed number. Using "numeric_std" package, the arithmetic right shift version of "shift_right" 
-- will be used to discard the last 16-bit of "a * a". In VHDL, this is called "operator overloading" where one function or operator has several versions and the appropriate one to use depends on the data type of 
-- the arguments. This "shift_right" by 16-bit disacrds "tmp(15 downto 0)" but at the same time will perform the sign extension for the "tmp(63 downto 48)". Because the original sign it "tmp(63)" will be moved 
-- 16-bit to the right to the new "tmp(47)", this sign bit will be replicated to fill the new "tmp(63 downto 48)".  If "a * a" or "tmp" is an unsigned number, the 16 MSbs will simly be filled with 0's. Next, a 
-- function called "resize" , also from "numeric_std", is used to adjust the size back to 32-bit. In this case the 32 MSbs are discarded and so it can be assigned back to the 32-bit 'a'. Remember that "shift_right" 
-- occurs first and so the 32 MSbs discarded here include a 32-bit sign-extension due ot the "shift_right". The end result is that "tmp(47 downto 16)" is assinged back to 'a' as in previous case. 
--
-- 9.3.4. MANDELBROT WITH FIXED-POINT ARITHMETIC CIRCUITS
--
-- Following is the VHDL code for the Mandelbrot system design example. For the design utilizing (external) SRAM , like on the DE1 and DE2-115 boards, since the SRAM has only one clock input, the FSM "Mandelbrot" must
-- also run on the "VGA_CLK" or the pixel clock. For the design utilizing (internal) onchip RAM, like on the DE1-SoC and DE10-Standard boards, since we use a dual-port RAM and we use dedicated clocks one for reading 
-- from the RAM (pclock) and one for writitng to the RAM (mclock). the FSM "Mandelbrot" must run on the clock that is writing to the RAM - "mclock".
--
--The Mandelbrot set calculations are based on fixed-point arithmetic with 16-bit integer and a 16-bit fraction. The fractal image can only be zoomed in for 9 times. After that the "scale" is too small to be represented by the 16-bit 
-- fractional part.
--
-- (Mandelbrot.vhd) 
--
-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit) 
-- Note: This design uses the Onchip - dual-port RAM for Video RAM
--
-- ... 
-- ......
-- ...
--
-- 9.4. Mandelbrot with Double Precision Floating-Point Numbers
--
-- As we have mentioned in Chapter 3, multipliers can be used casually in the modern digital designs. The above fixed-point version of the Mandlebrot system uses 40 9-bit multiplier blocks in Cyclone II and Cyclone IV E,
-- and 17 DSP blocks in Cyclone V FPGA. These multipliers actually form a dedicated datapath for the calculations of Mandelbrot equtions. In this section, we will see that even floating-point arithmetic circuits be 
-- incorporated into the modern digital designs without much difficulty. A floating-point number is actually a packed data, as we will see later, and therefore the floating-point arithmetic circuits require pre- and post- 
-- processing on top of the actual arithmetic operations. Floating-point arithmetic circuits are several times more complex than their integer counterparts. For modern digital designs, IP cores for floating-point arithmetic 
-- cicruits are readily available, and the FPGA provides more than enough hardware for the inclusion of the floating-point arithmetic circuits in the designs. Actually, we will use several of them in the following design 
-- for the floating-point version of the Mandelbrot system. 
--
-- 9.4.1. FLOATING-POINT NUMBER STANDARD 
-- 
-- Real numbers are usually represented using floating-point numbers instead of fixed-point numbers. The floating-point numbers provide better range and resolution for real number representations. Floating-point number 
-- representations use format similar to scientific notations. The floating-point number standard IEEE 754 has been used in almost all modern CPUs and digital systems. In C and C++ high level languages, "float" and "double" 
-- refers to the IEEE 754 single precision and double precision formats, respectively. A single precision floating-point number uses one 32-bit word and a double precision number uses a 64-bit word.
--
--                                                                      +--+---------+-------------------------+         
--                                                                      | S|    E    |            M            |
--                                                                      +--+---------+-------------------------+
--                                                                       31 30     23 22                      0
--                                                                     
--                  
--                                     +--+------------+-------------------------------------------------------+ 
--                                     | S|      E     |                                     M                 |
--                                     +--+------------+-------------------------------------------------------+
--                                      63 62        52 51                                                    0 
--										   
--                                        Fig. 9.21. IEEE 754 single and double precision floating-point formats.
--
-- Fig. 9.21. shows the IEEE 754 single and double precision floating-point formats. In each case, three numbers, S = sign, E = exponent and M = mantissa, are packed into a 32-bit or a 64-bit data. respectively. The numbers 
-- represented by such format are: 
--
--    Real = (-1)^S * 2^(E-l) * 1.M        (9.4) 
-- 
-- where l = 2^(e-1) - 1 with 'e' the length of 'E' field. The single precision's 2^(E-l) ranges from 2^(-126) to 2^(127) and the range for double precision is from 2^(-1022) to 2^(1023). The range is limited by the special 
-- representations for zero, infinity and not-a-number. The "1.M" is the significant part of the number is always normalized so it is greater than or equal to one and is always less than two. Therefore, the significan is 
-- always in the form of "1.M" and the leading '1' need not be saved or represented in the number format and thus become hidden. IEEE 754 also defined several exceptions: 
--
--   -- zero is represented by E = M = 0. Since there is no rule on the sign bit, both +0 and -0 exist. 
--   -- Infinity is represetented by an all 1's E and an 0's M. There may be +inf and -inf. 
--   -- Not-a-number (NaN) is when E is all 1's but M is not all 0's. This is usually a result of an overflow or underflow due to an arithmetic operation, or due to a divide by zero error. 
--
-- The "precision" of the floating-point number format can be seen form the smallest number closest to zero. For the single precision floating-point format, the smallest number is:
--
--   2^(-126) = (approx.) 1.1755 * 10^(-38)      (9.5)
--
-- For the double precision floating-point format, the smallest number is:
--
--   2^(-1022) = (approx.) 2.2251 * 10^(-308)    (9.6)
--
-- Let us now use the two constants from the Mandelbrot calculations to clearly illustrate that a floating-point number is not a number in conventional sense. As mentioned earlier, it is a 64-bit word packetd with three numbers. 
-- First, the "limit" for convergence test has been set at 8. Using the format in (9.4) the decimal number '8' is expressed as:
--
--    8 = (-1)^0 * 2^3 * 1.0   (9.7)
-- 
-- such that: 
--    -- 'S' = 0,
--    -- 'E' = 3 + 1023 = 1026 = b"10000000010"  (11 bits), and 
--    -- 'M' = .0 = b"0000000000000000000000000000000000000000000000000000" (52 bits)
--
-- When we pack all three numbers together, according to Fig.9.21., and read it as a hexadecimal number, the double precision floating-point representation of 8 is: x"4020000000000000" (64 bits)
--
-- The next example is the initial limit 0.01. Using the equation (9.4), we find. 
--
--    0.01 = (-1)^0 * 2^(-7) * 1.28    
-- 
-- such that: 
--    -- S = 0,
--    -- E = -7 + 1023 = 1016 = b"01111111000" (11 bits),
--    -- M = .28 = b"0100011110101110000101000111101011100001010001111011" (52 bits)
-- 
-- The double precision floating-point representation of 0.01 is: x"3F847AE147AE147B".
--
--
-- 9.4.2. INTEL's (ALTERA's) FP MEGAFUNCTIONS
--
-- Intel's (previously known as Altera) provides many floating-point arithemtic megafunctions. The Mandelbrot system uses only four of them: "ALTFP_ADD_SUB", "ALTFP_MULT", "ALTFP_COMPARE" and "ALTF_CONVERT". These megafunctions 
-- are all obtained by using the "MegaWizard Plug-In Manager" from Quartus II. Once a megafunction is created, it will be placed in a ".pid" hierarchy that includes the VHDL file of the megafunction. As in previous casses, we 
-- will directly use these megafunctions as components in the VHDL code.
-- 
-- Figure 9.22. shows the screenshot when creating an "ALTFP_ADD_SUB". We will create two types of "ALTFP_ADD_SUB" for this design: addition only and subtraction only. Every floating-point megafunction has a clock input and a 
-- selectable latency number. The latency is the number of clock cycles from when the input is inserted to when the output is valid. The "ALTFP_ADD_SUB" is the slowest among the four we used here. The minimum output latency is 
-- 7. This means that we will have to wait seven clock cycles before the output is ready. Floating-point addition and subtraction turn out to be the most costly floating-point arithmetic operations. To perform such additions or 
-- subtractions, the two operands must be aligned first. This means that the exponent of the two operands are compared and the significance, the 1.M part, of one of the operand must be shifted to aligned with the other before 
-- the addition or subtraction can be performed. Once the sum or difference is obtained, the result must be "normalized" to the IEEE 754 standard. The IEEE 754 standard also includes a set of rounding rules that must be followed.
-- The "Resource Usage" on the lower left of Fig. 9.22 reports that 302 lut + 688 reg will be used for this double precision floating-point adder. The "lut"  or lookup table actually means logic celsss, and "reg" referes to the 
-- dedicated registers. The "subtraction only" version uses exactly the same amount of hardware.
--
-- 
--
--                 ........
--                 ........
--                 ........
--
--        Fig. 9.22. ALTFP_ADD_SUB
--
--
-- Figure 9.23 shows the screenshot of creating a double precision floating-point multiplier. The "ALTFP_MULT" will use the built-in multipliers when we choose the option to "use dedicated multiplier circuitry". At the lower left 
-- corner, "Resource Usage" indicates that 7 "dsp_9bit" will be used. The "dsp_9bit" means the built in 9-bit multiplier blocks. The floating-point multiplier uses 18 dsp_9bit + 345 lut + 519 reg. When we choose to create a double 
-- precision floating-point multiplier without dedicated multiplier circuitry, the resource usage is 1683 lut + 1713 reg. Because the Cyclone II FPGA on the DE1 board has only 52 9-bit multiplier blocks, we will use both types of 
-- multipliers for the DE1 version.  This floating-point multiplier has a minimum output latency of 5 clock cycles. This is two clock cycles faster than the "ALTFP_ADD_SUB" because floating-point multiplication is quite straight-
-- forward.
--
--                 ........
--                 ........
--                 ........
--        
--        Fig. 9.23. ALTFP_MULT
--
--
--
--                ........
--                ........
--                ........
--       
--       Fig. 9.24. ALTFP_COMPARE
--
--
-- Since floating-point numbers are actually packed data, comparing two floating-point numbers is not a simple operation. Therefore, we use "ALTFP_COMPARE" to perform the comparison. This circuit has outputs for all six Boolean relations, 
-- as shown in Fig. 9.24. However, we choose to have only "agb", or "a greater than b", output generated. For Mandelbrot calculations, we need to perform a comparison ot the pre-defined "limit". The comparator uses only 103 lut + 1 reg.
-- The minimum output latency is one clock cycle.
--
-- "ALTFP_CONVERT" can be configured to perform various functions, as shown in Fig. 9.25. Here, we choose to convert an 11-bit integer to a double precision floating-point number. For the Mandelbrot calculation, we need to convert "x -320" 
-- and "239 - y", or "mouse_x -320" and "239 - mouse_y" to double precision floating numbers before they are processed further. The minimum output latency of the converter is 6 clock cycles. The converter uses 33 lut + 205 reg.
--
--   
--            ........
--            ........
--            ........
--   
--   Fig. 9.25. ALTFP_CONVERT
--
-- 
-- 9.4.3 DATAPATHS
--
-- Datapath is often associated with the design of CPU, however, it merely means a collection of functional units. There are two types of datpaths: dedicated and configurable. In this design example, we will see both types of datapaths. 
-- First, we shall re-examine the Mandelbrot calculcations as shown in the pseudo-codes in Section 9.3. In each iteration, three values are calculated:
--
--   a = a * a - b * b + mx  -- (or  a = a^2 - b^2 + mx)
--   b = 2 * a * b + my      -- (or  b = 2*a*b + my)
--   tmp = a * a + b * b     -- (or  a = a^2 - b^2 + mx)
--
-- 
--                         +------------+                  +------------+   sqab2    +------------+
--    a >-----*-----/----->| ALTFP_MULT |          *------>|    ALTFP_  |-----/----->| ALTFP_MULT |
--            |     64     | Multiplier |    sqa   |       |   ADD_SUB  |     64     |   COMPARE  |-------> greater
--            |            |    _SQA    |-----/----*       |    Adder   |            | Comparator |
--            *-----/----->|            |    64    |  *--->|    _SQAB   | limit --/->|            |
--            |     64     +------------+          |  |    +------------+        64  +------------+
--            |                                    |  |  
--            |            +------------+          |  |    +------------+     sqb    +------------+
--    b >-*---+-----/----->| ALTFP_MULT |    sqb   *--+--->|    ALTFP_  |-----/----->| ALTFP_MULT |
--        |   |     64     | Multiplier |-----/-------*    |   ADD_SUB  |     64     |   ADD_SUB  |---/---> nexta
--        |   |            |    _SQB    |    64       |    | Subtractor |            |    Adder   |   64
--        *---+-----/----->|            |             *--->|    _SQAB   |    mx --/->|    _MX     |
--        |   |     64     +------------+                  +------------+        64  +------------+
--        |   |                                         
--        |   |            +------------+       ab         +------------+     ab     +------------+       
--        |   +-----/----->| ALTFP_MULT |-------/--------->| ALTFP_MULT |-----/----->| ALTFP_MULT |  
--        |         64     | Multiplier |      64          | Multiplier |     64     | Multiplier |---/---> nextb   
--        |                |    _AB     |                  |    _2AB    |            |    Adder   |   64
--        *---------/----->|            |     two=2 ---/-->|            |    mx --/->|    _MY     |
--                  64     +------------+              64  +------------+        64  +------------+
--             
--                               Fig.9.26. Mandelbrot claculation datapath.
--
-- Then, "tmp > limit" is tested, and the loop count is checked. Fig.9.26 shows the Mandelbrot calculation datapth design. This is a dedicated datapth because it simply provides the paths for the above set of three calculations, including the 
-- comparison "tmp > limit". All data lines in this datapth are 64-bit for the double precision floating-point numbers, except for the "greater" signal from the comparator. 
--
-- The first column in the datapth has three multipliers. The first "multiplier_SQA" performs "a * a" and produces "sqa" = a^2. The "multiplier_SQB" performs "b * b" and produces "sqb" = b^2. The last "multiplier_AB" performs "a * b" and produces "ab".
-- The second column also has three units. The first "ALTFP_ADD_SUB" is configured as "addition only" and performs "sqab2" = "sqa" + "sqb" = a^2 + b^2. The second "ALT_FP_ADD_SUB" is configured as "subtraction only" and performs "sqab" = "sqa" - "sqb" =
-- = a^2 - b^2. The last unit of the second column is a "ALTFP_MULT" that performs "twoab" = "two" * "ab" = 2ab. Here "two" is a constant '2' in the double-precision floating-point number format but stored as "std_logic_vector(63 downto 0)". The third 
-- column also has three units to complete the calculations. The first unit is an "ALTFP_COMPARE" to test the condition "sqab2 > limit". The constant "limit" is '8' in the double precision floating-point number format. As shown in Fig. 9.24, the one 
-- output we choose is "agb" and so the output "greater" = '1'  when "sqab2" > "limit". The second unit uses and "addition only" "ALTFP_ADD_SUB" to produce "nexta" = "sqab" + "mx" = a^2 - b^2 + mx. The third unit is also an "addition only" "ALTFP_ADD_SUB" 
-- that generates "nextb" = "twoab" + "my" = 2ab + my.
--
-- The inputs to this datapath are "a" and "b", and the two values and one comparison result are available at the outputs on the other end. The delay for "ALTFP_MULT" is 5 clock cycles, for "ALT_ADD_SUB" is 7 clock cycles and for "ALTFP_COMPARE" is 1 
-- clock cycle. We may easily derive that from the insertions of "a" and "b" to the generation of valid "greater" is 13 clock cycles, to "nexta" is 19 clock cycles, and to "nextb" is 17 clock cycles. To use this datapath properly, "a" and "b" are fed to 
-- the inputs, the FSM will then wait for 19 clock cycles before retrieving "nexta" and "nextb" for the new "a" and "b" and to check "greater" for loop control. This datapath uses four "ALTF_MULT", four "ALTFP_ADD_SUB" and one "ALTFP_COMPARE".
--
--              
--              
--                            +---+                                                                                 +-------------+  newmx     
--                            |    \            +-------------+                                              cx --/-->|    ALTFP_   |-----/---->
--              x-320  ---/-->|     \           |    ALTFP    |        +---+                +-------------+      64   |   ADD_SUB   |    64     
--                       11   |    M | (convx)  |   _CONVERT  | fpx    |    \   scale --/-->|  ALTFP_MULT |  newx     |    Adder    |
--                            |    U |---/----->| Converter_X |---/--->| 0   \         64   |  Multiplier |-----/---->|     _X      |
--                            |    X |  11      |             |  64    |    M |             |      _X     |    64     +-------------+
--        mouse_x-320 ----/-->|     /           +-------------+        |    U |-------/---->|             |
--                       11   |    /                                   |    X |    64       +-------------+
--                            +---+                 half = 0.5 ---/--->| 1   / 
--                                                               64    |    /^  
--                                                                     +---+ |
--                                                                           |
--                                                          factor ----------*
--                                              
--                                              
--
--                             +---+                                                                                 +-------------+  newmy     
--                             |    \            +-------------+                                              cy --/-->|    ALTFP_   |-----/---->
--               239-y  ---/-->|     \           |    ALTFP    |        +---+                +-------------+      64   |   ADD_SUB   |    64     
--                        11   |    M | (convy)  |   _CONVERT  | fpy    |    \   scale --/-->|  ALTFP_MULT |  newy     |    Adder    |
--                             |    U |---/----->| Converter_Y |---/--->| 0   \         64   |  Multiplier |-----/---->|     _Y      |
--                             |    X |  11      |             |  64    |    M |             |      _Y     |    64     +-------------+
--         239-mouse_y ----/-->|     /           +-------------+        |    U |-------/---->|             |
--                        11   |    /                                   |    X |    64       +-------------+
--                             +---+                    two = 2 ---/--->| 1   / 
--                                                                64    |    /^  
--                                                                      +---+ |
--                                                                            |
--                                                           factor ----------*
--                                               
--
--                                     Fig.9.27. Center and zoom configurable datapth. 
--
--
-- Besides the calculations performed by the Mandelbrot calculation datapath, there are other calculations to determine the center of the display. Initially, "cx" and "cy" are reset to 0's so the display will center on (0, 0) of the complex plane. The 
-- VGA screen coordinates must be transformed to the complex plane coordinates and factored by the current "scale": 
--
--    mx = cx + (x - screen_width/2) * scale
--    my = cy + (screen_height/2 - 1 - y) * scale 
--
-- When user click the mouse button to zoom in or zoom out, the mouse cursor position becomes the new center. Therefore the new "cx" and "cy" are calculated as:
--
--    cx = cx + (mouse_x - screen_width/2) * scale 
--    cy = cy + (screen_height/2 - 1 - mouse_y) * scale 
--
-- Both set of calculations are identical except that the inputs to the first set of calculations are "x" and "y" and those for the second set are "mouse_x" and "mouse_y". Fig. 9.27 shows the datapath design to carry out these calculations. The multiplexers
-- on the far left side are used to select whether "x" and "y", or, "mouse_x" or "mouse_y" are used in the calculations. The "ALTFP_CONVERT" is configured to convert a 11-bit integer to a double precision floating-point number: "fpx" or "fpy". When 
-- "factor" = '0', "fpx" and "fpy" will continue on to be multiplied with "scale" and added with "cx" or "cy" to produce "newmx" or "newmy". When we are using this datapath to calculate the new "mx" and "my" values, "newmx" will be assigned to "mx" and "newmy"
-- will be assigned to "my" when they are valid after 18 clock cycles. When computing for "cx" and "cy", "newmx" is assigned to "cx" and "newmy" to "cy" after 18 clock cycles. We may say that this datapth is configurable. For the zoom functions, we also 
-- need to calculate the new "scale":
--
--    if(zin = 1) then scale = scale / 2;
--    if(zout = 1) then scale = scale * 2;
--
-- Instead of figuring out which calculation should be performed, we will compute both since the datapath has two multipliers readily available. One of the inputs to the "multiplier_X" and "multiplier_Y" are from multiplexers controlled by the signal "factor".
-- When "factor" = '0', "fpx" or "fpy" are fed to the multipliers. When "factor" = 1, the constant "half" = 0.5 is fed to "multiplier_X" and constant "two" = 2 is fed to "multiplier_Y". After 5 clock cycles "0.5 * scale" is available at "newx" and "2 * scale" 
-- is available at "newy".
--
--
-- 9.4.4 MANDELBROT WITH FLOATING-POINT ARITHMETIC CIRCUIT 
--
-- The following is the VHDL description of the Mandelbrot system with double precision floating-point numbers. Due to the limited number of built-in multipliers on DE1's Cyclone II FPGA, this version has only two "ALTF_MULT", named "FP_MUL2", with dedicated
-- multiplier circuitry. The other four "FP_MUL" have no dedicated multiplier circuitry. The DE2-115, DE1-Soc and DE10-Standard versions have all six "ALTFP_MULT" components built from dedicated multiplier circuitry.
--
-- (mandelbrot_fp.vhd
--
-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit) 
-- Note: This design uses the Onchip - dual-port RAM for Video RAM

LIBRARY IEEE;
   USE IEEE.std_logic_1164.all;
   USE IEEE.numeric_std.all; 

ENTITY Mandelbrot_FP IS 
   GENERIC(
	  EXT_CLK_FREQ   : NATURAL := 50_000_000;
	  EXT_CLK_PERIOD : TIME    := 20.0000 ns;
	  VGA_WIDTH      : NATURAL := 640;
	  VGA_HEIGHT     : NATURAL := 480
   );
   PORT(
	  CLOCK_50M              : IN    STD_LOGIC;
	  KEY                    : IN    STD_LOGIC_VECTOR(3 downto 0);
	  VGA_PCLK               : OUT   STD_LOGIC;
	  VGA_R, VGA_G, VGA_B    : OUT   STD_LOGIC_VECTOR(7 downto 0);
	  VGA_HS                 : OUT   STD_LOGIC;
	  VGA_VS                 : OUT   STD_LOGIC;
	  VGA_BLANK              : OUT   STD_LOGIC;
	  HEX0, HEX1, HEX2, HEX3 : OUT   STD_LOGIC_VECTOR(6 downto 0);
	  PS2_CLK                : INOUT STD_LOGIC;
	  PS2_DAT                : INOUT STD_LOGIC
      -- Note: This design uses the Onchip (FPGA's own internal)- dual-port RAM . So we don't need an external SRAM interface.
   );
END ENTITY;
 
ARCHITECTURE DE10_STANDARD OF Mandelbrot_FP IS  
   ALIAS CLOCK    : STD_LOGIC IS CLOCK_50M; 
   ALIAS RESET_N  : STD_LOGIC IS KEY(0);
   CONSTANT SCREEN_WIDTH  : INTEGER := VGA_WIDTH;
   CONSTANT SCREEN_HEIGHT : INTEGER := VGA_HEIGHT;
   CONSTANT INIT_X_CURSOR  : NATURAL := VGA_WIDTH/2 - 1;
   CONSTANT	INIT_Y_CURSOR  : NATURAL := VGA_HEIGHT/2 - 1;
   
   CONSTANT LIMIT         : STD_LOGIC_VECTOR(63 downto 0) := X"4020000000000000"; -- 8 (dec)
   CONSTANT SCALE_INIT    : STD_LOGIC_VECTOR(63 downto 0) := X"3F847AE147AE147B"; -- 0.01 (dec)
   CONSTANT TWO           : STD_LOGIC_VECTOR(63 downto 0) := X"4000000000000000"; -- 2 (dec)
   CONSTANT HALF          : STD_LOGIC_VECTOR(63 downto 0) := X"3FE0000000000000"; -- 0.5 (dec)
   CONSTANT MAX_ITERATION : INTEGER := 256;
   
   SIGNAL mouse_X, mouse_Y         : signed(9 downto 0);  -- now, the "mouse_x" and "mouse_y" refers to the (relative) movement data (from -256 to +255),
   SIGNAL cursor_X, cursor_Y       : unsigned(9 downto 0);  -- "cursor_X" values: 0 to 639, "cursor_Y" values: 0 to 479
   SIGNAL mouse_rdy                : std_logic;
   SIGNAL lb, rb                   : std_logic;
   SIGNAL lb_buf, rb_buf           : std_logic_vector(1 downto 0); 
   SIGNAL disp                     : std_logic_vector(15 downto 0);
   SIGNAL done, mem_wr, vga_state  : std_logic; 
   SIGNAL zin, zout, ack           : std_logic;
   SIGNAL mem_in                   : std_logic_vector(7 downto 0);
   SIGNAL x                        : unsigned(9 downto 0); -- the VGA screen's "x" coordinate (0 to 639), indexing starts from 0 - at the top-right corner of the screen . In the screen coordinate system
   SIGNAL y                        : unsigned(8 downto 0); -- the VGA screen's "y" coordinate (0 to 479), indexing starts from 0 - at the top-right corner of the screen . In the screen coordinate system.
   SIGNAL convx, convy             : std_logic_vector (10 downto 0);
   SIGNAL cx, cy, newx, newy       : std_logic_vector(63 downto 0); -- the 'x' and 'y' coordinates of center , in the beginning of the program (initial values) for these is 0. In the Mandlebrot's coordinate system
                                                                    -- Moving the mouse cursor and selecting a new center, would lead to change of these values, each time we zoom-in/out. 
   SIGNAL mx, my, newmx, newmy     : std_logic_vector(63 downto 0); -- the 'x' and 'y' coordinates of Mandelbrot set , for this system the index 0 is at the center  of the screen
   SIGNAL scale                    : std_logic_vector(63 downto 0); -- scale factor 
   SIGNAL a, b, sqa, sqb, ab, sqab : std_logic_vector(63 downto 0);
   SIGNAL sqab2, twoab             : std_logic_vector(63 downto 0);
   SIGNAL fpx, fpy, fpmulx, fpmuly : std_logic_vector(63 downto 0);
   SIGNAL nexta, nextb             : std_logic_vector(63 downto 0);
   SIGNAL factor, greater          : std_logic;
   SIGNAL lp                       : unsigned(7 downto 0); -- inner loop max. 256 counts
   SIGNAL mclock                   : std_logic;
   
   TYPE state is (lp01, lp02, lp03, lp04, lp05, lp06, lp07, lp08, lp09, lp10, lp11, lp12, lp13, lp14, lp15, lp16, zoom);
   SIGNAL SV : state;
   TYPE zstate is (z01, z02, z03); 
   SIGNAL ZSV : zstate;
   
BEGIN 
   VGA : entity work.vga_mem_full 
   port map(
      CLOCK     => CLOCK                   ,
	  RESET     => not RESET_N             ,
	  PCLOCK    => VGA_PCLK                ,
	  MCLOCK    => mclock                  , 
	  MEM_ADDR  => std_logic_vector(y & x) ,
	  MEM_IN    => mem_in                  ,
	  MEM_WR    => mem_wr                  ,
	  CURSOR_X  => cursor_x                ,
	  CURSOR_Y  => cursor_y                ,
	  VGA_HS    => VGA_HS                  ,
	  VGA_VS    => VGA_VS                  ,
	  VGA_R     => VGA_R                   ,
	  VGA_G     => VGA_G                   ,
	  VGA_B     => VGA_B                   ,
	  VGA_BLANK => VGA_BLANK
   );
   
  PS2MOUSE : entity work.ps2mouse 
  generic map(
     EXT_CLK_FREQ      => 50_000_000, -- 50.0 [MHz] frequency equals ...
     EXT_CLK_PERIOD    => 20.0000 ns  -- ... 20.000 [nsec] period
  )
  port map(
     CLOCK        => CLOCK, 
     RESET        => not RESET_N,
     PS2_DAT      => PS2_DAT,
     PS2_CLK      => PS2_CLK,
     LEFT_BUTTON  => lb, 
     RIGHT_BUTTON => rb,
     MOUSE_X      => mouse_X,
     MOUSE_Y      => mouse_Y,
	 MOUSE_RDY    => mouse_rdy
  );
  
  display0 : entity work.sevenseg port map(disp( 3 downto  0), HEX0);
  display1 : entity work.sevenseg port map(disp( 7 downto  4), HEX1);
  display2 : entity work.sevenseg port map(disp(11 downto  8), HEX2);
  display3 : entity work.sevenseg port map(disp(15 downto 12), HEX3);
  disp <= x"D0AE" when done ='1' else x"B154"; -- "dOnE" or "BuSy"
  
  MOUSE_ZOOM: PROCESS(CLOCK, RESET_N) 
  --
  BEGIN 
     IF(RESET_N = '0') THEN 
        zin <= '0';
        zout <= '0';
        lb_buf <= "00";
        rb_buf <= "00";
        ZSV <= z01;
     ELSIF(RISING_EDGE(CLOCK)) THEN 
        CASE ZSV IS 
           WHEN z01 => 
              lb_buf <= lb_buf(0) & lb;
              rb_buf <= rb_buf(0) & rb; 
              ZSV <= z02;
           WHEN z02 =>
              If(lb_buf = "01") Then 
                 zin <= '1';
                 ZSV <= z03; 
              ElsIf(rb_buf = "01") Then 
                 zout <= '1';
                 ZSV <= z03;
              Else 
                 ZSV <= z01; 
              End If;
           WHEN z03 => 
              If(ack = '1') Then 
                zin <= '0';
                zout <= '0'; 
                ZSV <= z01;
              End If; 
           WHEN others =>     
              ZSV <= z01;
        END CASE;
     END IF;
  END PROCESS;  
  
  -- Process the received (relative) "mouse movement" from the PS/2 mouse component, and calculate the current (absolute) "cursor position" in screen coordinates (640 x 480)
  CURSOR_CALC: PROCESS(CLOCK, RESET_N) IS 
     variable tmpx, tmpy  : integer range -1024 to 1023;  		
  BEGIN 
     IF(RESET_N = '0') THEN 
	    tmpx := 0;
		tmpy := 0;
		cursor_X <= to_unsigned(INIT_X_CURSOR, 10);
		cursor_Y <= to_unsigned(INIT_Y_CURSOR, 10);
	 ELSIF(RISING_EDGE(CLOCK) AND (mouse_rdy = '1')) THEN 	
		tmpx := to_integer(cursor_X) + to_integer(mouse_x);
        tmpy := to_integer(cursor_Y) - to_integer(mouse_y);
        if(tmpx < 0)                then cursor_X <= to_unsigned(0, 10);
        elsif(tmpx >= SCREEN_WIDTH) then cursor_X <= to_unsigned(SCREEN_WIDTH-1, 10);
        else                             cursor_X <= to_unsigned(tmpx, 10);
        end if;
        if(tmpy < 0)                 then cursor_Y <= to_unsigned(0, 10);
        elsif(tmpy >= SCREEN_HEIGHT) then cursor_Y <= to_unsigned(SCREEN_HEIGHT-1, 10);
        else                              cursor_Y <= to_unsigned(tmpy, 10);
        end if;	
     END IF;
  END PROCESS;	 
  
  -----------------------------------------
  -- Mandelbrot (FP) Calculation Datapath
  -----------------------------------------
  Multiplier_SQA : entity work.altfp_mul 
  port map(
     clock => mclock,
     dataa => a,
	 datab => a,
	 result => sqa   -- a^2
  );
  
  Multiplier_SQB : entity work.altfp_mul
  port map(
     clock => mclock,
     dataa => b,
	 datab => b,
	 result => sqb  -- b^2
  );
  
  Multiplier_AB : entity work.altfp_mul
  port map(
     clock => mclock,
     dataa => a,
	 datab => b,
	 result => ab   -- a*b
  );

  Adder_SQAB : entity work.altfp_add
  port map(
     clock => mclock,
     dataa => sqa,
	 datab => sqb,
	 result => sqab2 -- (a^2 + b^2) 
  );  
  
  Subtractor_SQAB : entity work.altfp_sub
  port map(
     clock => mclock,
     dataa => sqa,
	 datab => sqb,
	 result => sqab  -- (a^2 - b^2) 
  );  
  
  Multiplier_2AB : entity work.altfp_mul 
  port map(
     clock => mclock,
	 dataa => ab,
	 datab => two, -- constant 2 (dec)
	 result => twoab  -- 2*a*b
  );
  
  Comparator: entity work.altfp_comp 
  port map(
     clock => mclock,
	 dataa => sqab2, -- (a^2 + b^2) 
	 datab => limit, -- constant limit
	 agb => greater  -- (a^2 + b^2) > limit ?
  );
  
  Adder_MX : entity work.altfp_add 
  port map(
     clock => mclock,
	 dataa => sqab, -- (a^2 - b^2) 
	 datab => mx, 
	 result => nexta -- (a^2 - b^2) + mx 
  );
  
  Adder_MY : entity work.altfp_add 
  port map(
     clock => mclock,
	 dataa => twoab, -- 2*a*b
	 datab => my, 
	 result => nextb -- 2*a*b + my 
  );
  
  -------------------------------------
  -- Center and Zoom Datapath 
  -------------------------------------
  Converter_X : entity work.altfp_conv 
  port map(
     clock => mclock,
	 dataa => convx,
	 result => fpx
  );
  
  Converter_Y : entity work.altfp_conv 
  port map(
     clock => mclock,
	 dataa => convy,
	 result => fpy
  );
  
  Multiplier_X : entity work.altfp_mul 
  port map(
     clock => mclock,
	 dataa => scale,
	 datab => fpmulx,
	 result => newx
  );
  fpmulx <= fpx when factor = '0' else half;
  
  Multiplier_Y : entity work.altfp_mul 
  port map(
     clock => mclock,
	 dataa => scale,
	 datab => fpmuly,
	 result => newy
  );
  fpmuly <= fpy when factor = '0' else two;
  
  Adder_X: entity work.altfp_add 
  port map(
    clock => mclock,
	dataa => cx,
	datab => newx,
	result => newmx
  );
  
  Adder_Y: entity work.altfp_add 
  port map(
    clock => mclock,
	dataa => cy,
	datab => newy,
	result => newmy
  );
  
  MANDELBROT_FP: PROCESS(RESET_N, mclock) IS 
     variable delay : integer range 0 to 20;
  BEGIN 
     IF(RESET_N = '0') THEN 
	    mem_wr <= '0'; 
	    scale <= scale_init;
		cx <= (others => '0');
		cy <= (others => '0');
		factor <= '0';
		done <= '0';
		SV <= lp01;
	 ELSIF(RISING_EDGE(mclock)) THEN 
        CASE SV IS 
		   WHEN lp01 => 
              ack <= '0';
              x <= to_unsigned(0, 10); -- initialization 			  
		      y <= to_unsigned(0, 9) ; -- x = 0 and y = 0
			  done <= '0';
			  SV <= lp02;
		   WHEN lp02 => 
		      convx <= std_logic_vector(resize(signed(x) - screen_width/2, 11));
		      convy <= std_logic_vector(resize(screen_height/2 - 1 - signed(y), 11));
			  factor <= '0';
			  delay := 0;
			  SV <= lp03;
		   WHEN lp03 =>
		      if(delay >= 18) then 
			     SV <= lp04; 
			  else 
			     delay := delay + 1;
		      end if;
		   WHEN lp04 => 
		      mx <= newmx;
			  my <= newmy;
              a <= newmx; 
		      b <= newmy; 
			  delay := 0;
			  lp <= x"00";
			  SV <= lp05;
		   WHEN lp05 => 
		     if(delay >= 19) then 
			    SV <= lp06;
			 else 
			    delay := delay + 1;
			 end if;
		   WHEN lp06 =>
		      lp <= lp + 1;
		      a <= nexta;
			  b <= nextb;
			  SV <= lp07; 
		   WHEN lp07 =>
		      if(lp = 0 or greater = '1') then 
			     SV <= lp09;
			  else 
			     delay := 0;
				 SV <= lp05;
			  end if;
		   WHEN lp09 => 
		      mem_wr <= '1'; 
			  mem_in <= std_logic_vector(lp); 
			  SV <= lp10; 
		   WHEN lp10 => 
 		      x <= x + 1;
			  SV <= lp11;
		   WHEN lp11 => 
		      mem_wr <= '0'; 
			  If(x > screen_width - 1) then 
			     x <= to_unsigned(0, 10); 
				 y <= y + 1;
				 SV <= lp12;
			  Else 
			     SV <= lp02;
			  End If; 
		   WHEN lp12 => 
              If(y > screen_height -1) then 
			     SV <= lp13; 
			  Else 
			     SV <= lp02;
			  End If;
           WHEN lp13 =>
              done <= '1';
              If(zin = '1' or zout = '1') then  
                 convx <= std_logic_vector(resize(signed(cursor_x) - screen_width/2, 11));
				 convy <= std_logic_vector(resize(screen_height/2 - 1 - signed(cursor_y), 11));
				 factor <= '0';
				 delay := 0;
			     SV <= lp14;
			  End If;
		   WHEN lp14 => 
              if(delay >= 18) then 
                SV <= lp15;			  
			  else 
			    delay := delay + 1;
			  end if;
		   WHEN lp15 =>
		      cx <= newmx;
			  cy <= newmy;
			  factor <= '1';
			  delay := 0;
			  SV <= lp16;
		   WHEN lp16 =>
		      if(delay >= 5) then 
			     SV <= zoom; 
			  else 
			     delay := delay + 1;
			  end if;
		   WHEN zoom =>
		      If(zin = '1') Then 
			     scale <= newx;
			  Elsif(zout <= '1') Then 
			     scale <= newy;
			  End If; 
			  ack <= '1'; 
			  factor <= '0';
			  SV <= lp01; 
		   WHEN others =>
		      SV <= lp01;
	    END CASE;
	 END IF;
  END PROCESS;
  
END ARCHITECTURE;
 