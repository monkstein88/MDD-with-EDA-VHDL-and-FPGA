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
--         |    Y   |    X   |    Y   |    X   | always | middle |  right |  left  |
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
--
   library IEEE;
   use IEEE.std_logic_1164.all;
   use IEEE.numeric_std.all;
   
   entity ps2mouse is 
      generic(
         EXT_CLK_FREQ : natural := 50_000_000; -- 50.0 [MHz] frequency equals ...
         EXT_CLK_PERIOD : time := 20.0000 ns;  -- ... 20.000 [nsec] period
		 PS2_ASSER_DLY  : time := 100 us -- for PS2_CLK assertion delay to interrupt the PS2 mouse.
	  );
	  port(
         CLOCK   : in std_logic;
		 RESET   : in std_logic;
         PS2_DAT : inout std_logic;
         PS2_CLK : inout std_logic;		 
		 LEFT_BUTTON  : out std_logic;
		 RIGHT_BUTTON : out std_logic;
		 MOUSE_X : buffer signed(9 downto 0);  -- now, the "mouse_x" refers to the (relative) movement data (from -256 to +255), not a (absolute) screen position anymore (0 to 639)
		 MOUSE_Y : buffer signed(9 downto 0);   -- now, the "mouse_y" refers to the (relative) movement data (from -256 to +255), not a (absolute) screen position anymore (0 to 479)
	     MOUSE_RDY: OUT std_logic
	  );
   end entity;
   
   architecture mouse of ps2mouse is 
      constant delay_range : natural := PS2_ASSER_DLY / EXT_CLK_PERIOD;  -- for 100 [us]
	  signal rxbuf, txbuf         : std_logic_vector(7 downto 0);
	  signal byte1, byte2, byte3  : std_logic_vector(7 downto 0);
	  signal ps2clkd, RT          : std_logic; -- "RT" = '0' - receiver is working, and the transmitter is in reset state. "RT" = '1' - transmitter is working, and the receiver is in reset state (it can also be restarted this way)
	  signal ps2clkb, ps2datb     : std_logic;
	  signal tdone, rdone         : std_logic;
	  
	  type state is(init0, init1, init2, init3, init4, init4a, init4b, 
	                init4c, init5, init6, init7, init8, init9, inita, 
					dr0, dr1, dr2, dr3, dr4, dr5, dr6, dr7);			
	  signal SV : state;
   begin 
      PS2_CLK <= '0' when ps2clkb = '0' else 'Z';
	  PS2_DAT <= '0' when ps2datb = '0' else 'Z';
      -----------------------------------------
	  --- PS/2 mouse interface and controller
	  -----------------------------------------
	  mouse_controller: process(CLOCK, RESET) is 
	     variable delay_count : integer range 0 to delay_range+1;  
	  begin
	     if(RESET = '1') then 
		    RT <= '0'; 
	        ps2clkb <= '1';
			left_button <= '0';  -- zero the flags for the button press - no press
		    right_button <= '0';  -- zero the flags for the button press - no press
		    mouse_x <= to_signed(0, 10);  -- (initially) we don't have any movement data, so it is 0
			mouse_y <= to_signed(0, 10);  -- (initially) we don't have any movement data, so it is 0
			MOUSE_RDY <= '0';
			SV <= init0; 
		 elsif(rising_edge(CLOCK)) then 
		    case SV is 
			   ------------------------ Initialize & Configure the PS2 device --------------------------------
		       when init0 => -- Prepare the PS/2 device transmission
			      RT <= '0'; -- disable Transmission (enable receiver
				  ps2clkb <= '0'; -- assert PS2_CLK line to '0'
			      delay_count := 0; 
			      SV <= init1;
			   when init1 => -- Wait for 100 [us] to alert PS/2 device
			      if(delay_count > delay_range - 1) then 
			         SV <= init2; 
				  else 
				     delay_count := delay_count + 1;
				  end if; 
			   when init2 => -- Release the PS2_CLK, load the PS/2 mouse command and enable transmission ...
                  RT <= '1';  -- enable transmission 
				  txbuf <= x"FF"; -- 0xFF : mouse reset 
			      ps2clkb <= '1' ; -- release PS2_CLK
				  SV <= init3;
			   when init3 => -- Wait/Loop till the PS/2 mouse command is sent, then proceed to next state.
			      if(tdone = '1') then 
				     RT <= '0'; -- turn off transmission, set back to receiving PS/2 responses 
					 SV <= init4; 
				  end if;
			   when init4 => 
			      if(rdone = '1') then -- Wait till the response back from the PS/2 mous is complete and then read it
			         if(rxbuf = x"F4") then  -- If it is the expected response - correct mouse responce
					    RT <= '1'; -- reset the receiver, so to prepare for another read operation
						SV <= init4a;  -- proceed to second read
					 else -- reset failed ... 
					    SV <= init0; -- ... so try again 
					 end if;
				  end if;
			   when init4a => 
			      RT <= '0';  -- turn off transmission, set back to receiving PS/2 responses 
				  SV <= init4b; 
			   when init4b =>
			      if(rdone = '1') then  -- Again, wait till the response from the PS/2 mouse is complete and then read it ...
				     if(rxbuf = x"AA") then  -- If it is the expected response - correct mouse responce
					    RT <= '1';    -- reset the receiver, so to prepare for another read operation
						SV <= init4c ; -- proceed to third read
					 else 
					    SV <= init0; -- retry if failed
					 end if;
				  end if;
			   when init4c => 
			      RT <= '0';  -- turn off transmission, set back to receiving PS/2 responses 
				  SV <= init5; 
			   when init5 => 
			      if(rdone = '1') then  -- Again, wait till the response from the PS/2 mouse is complete and then read it ...
				     if(rxbuf = x"00") then  -- If it is the expected response - correct mouse ID ...
					    SV <= init6;  -- ... proceed further.
					 else 
					    SV <= init0;  -- retry if failed 
					 end if;
			      end if;
			   when init6 => -- Force the PS2_CLK to '0' for 100 [us]	  
			      RT <= '0'; -- turn off transmission
                  ps2clkb <= '0'; -- assert '0' on PS2_CLK 
                  delay_count := 0; -- prepare for the delay 
                  SV <= init7;
			   when init7 => -- Wait till the 100 [us] delay expires 
			      if(delay_count > delay_range - 1) then 
				     SV <= init8;
				  else 
				     delay_count := delay_count + 1;
				  end if;
			   when init8 =>  -- After the delay, transmit another command to the PS/2 mouse device
			      RT <= '1';  -- enable transmission. 
				  txbuf <= x"F4"; -- 0xF4: enable mouse report 
				  ps2clkb <= '1'; -- release PS2_CLK 
				  SV <= init9;
			   when init9 =>  
			      if(tdone ='1') then -- Wait till the transmission is done and then ... 
				     RT <= '0';  -- ... turn off transmission, and prepare for subsequent read 
				     ps2clkb <= '1'; -- release PS2_CLK
					 SV <= inita; 
				  end if;
			   when inita => 
			      if(rdone = '1') then -- Wait till the readout is done and then ... 
			         if(rxbuf = x"F4") then  -- Check if it is the expected response - correct mouse responce 
					    SV <= dr0; -- Initialization and Configuration are done. Proceed to the next type of states.
					 else 
					    SV <= init6; -- retry if failed
					 end if;
				  end if;
			   -----------------  PS/2 Mouse Initialization done, proceeding to continous readout --------------
			   
			   ---------------- Continous readout of the 3-byte data packet of PS/2 mouse device ----------------
			   when dr0 => 
			      left_button <= '0';  -- zero the flags for the button press
				  right_button <= '0';
				  mouse_x <= to_signed(0, 10);  -- (initially) we don't have any movement data, so it is 0
				  mouse_y <= to_signed(0, 10);  -- (initially) we don't have any movement data, so it is 0
				  if(rdone = '0') then -- wait till the next read cycle, for a rising edge 
				     SV <= dr1;
				  end if;
			   when dr1 =>
			      MOUSE_RDY <= '0';	-- Mouse movement data is about to be acquired - so signal that it is not ready
			      if(rdone = '1') then -- Wait till a data byte of the packet is received
				     byte1 <= rxbuf; -- First byte 
					 SV <= dr2; 
				  end if;
			   when dr2 => 
			      if(rdone = '0') then 
				     SV <= dr3; 
				  end if;
			   when dr3 => 
			      if(rdone = '1') then 
				     byte2 <= rxbuf;  -- Second byte 
				     SV <= dr4; 
				  end if;
			   when dr4 => 
			      if(rdone = '0') then  
                     SV <= dr5;
                  end if;				  
			   when dr5 => 
			      if(rdone = '1') then 
				     byte3 <= rxbuf; -- Third byte 
					 SV <= dr6; 
				  end if;
			   when dr6 => -- Associate/Distrbute the received bits and data to the appropriate contro signals
			      left_button <= byte1(0);
				  right_button <= byte1(1);
				  mouse_x <= signed(byte1(4)&byte1(4)&byte2);
				  mouse_y <= signed(byte1(5)&byte1(5)&byte3);
				  SV <= dr7;
			   when dr7 => 
				  if(rdone = '0') then 
				     MOUSE_RDY <= '1' ; -- Mouse movement data is ready MOUSE_RDY <= '1' ; -- Mouse movement data is ready
				     SV <= dr1;
				  end if;
			   when others =>
			      SV <= init0;
		    end case;
		 end if;
	  end process;
	  
	  ------------------------------------------------
	  --Debounce circuit to filter PS2CLK
	  ------------------------------------------------
	  ps2clk_debounce : entity work.debounce
	  generic map(
	     CLK_FREQ => EXT_CLK_FREQ,
		 CLK_PERIOD => EXT_CLK_PERIOD,
		 DEB_TIME => 100 ns
	  )
	  port map(
	     pin    => PS2_CLK,
	     output => ps2clkd,
	     clock  => CLOCK
	  );
	  
      ----------------------------------------------
      -- The PS/2 mouse transmitter 
      ----------------------------------------------
      transmitter : process(ps2clkd, RESET, RT) is 
         -- -1 => start bit, 0-7 => data bits,
         --  8 => parity bit, 9 => stop bit 
         variable index : integer range -1 to 9;
      begin 
         if(RESET='1' or RT='0') then   -- "RT" = '0' the receiver is working
            index := -1;
            tdone <= '0';
            ps2datb <= '1';
         elsif(index = -1) then  -- issue a start bit = '0'
            ps2datb <= '0';
            index := index + 1;
         elsif(falling_edge(ps2clkd)) then  -- Shift-out/Write data on Falling Edge ...
            if(index >= 0 and index < 8) then     -- data bits 0 to 7 (from LSb to MSb)
               ps2datb <= txbuf(index);   
               index := index + 1;
            elsif(index = 8) then   -- parity bit (odd)
               ps2datb <= not(txbuf(7) xor txbuf(6) xor txbuf(5) xor txbuf(4) xor txbuf(3) xor txbuf(2) xor txbuf(1) xor txbuf(0)); 
               index := index + 1;
            elsif(index = 9) then   -- issue a stop bit = '1'
               ps2datb <= '1';    
               tdone <= '1';
               index := -1;
            end if;
         end if;
      end process transmitter;
        
	  ----------------------------------------------
	  -- The PS/2 mouse receiver 
	  ----------------------------------------------
	  receiver : process(ps2clkd, RESET, RT) is 
	     -- -1 => start bit, 0-7 => data bits,
	     --  8 => parity bit, 9 => stop bit 
	     variable index : integer range -1 to 9;
	  begin 
	     if(RESET='1' or RT='1') then   -- "RT" = '1' the transmitter is working
	        index := -1;
	        rxbuf <= (others => '0');
	        rdone <= '0';
	     elsif(rising_edge(ps2clkd)) then -- Sample/Read data on the Rising Edge ...
	        if(index = -1) then  -- idle condition
	           if(PS2_DAT = '0') then   -- wait till start bit = '0' is acquired
	              index := index + 1; 
	           end if;
	           rdone <= '0';
	        elsif(index >= 0 and index < 8) then  -- data bits 0 to 7 (from LSb to MSb)
	           rxbuf(index) <= PS2_DAT;   
	           index := index + 1;
	        elsif(index = 8) then   -- parity bit (odd)
	           -- parity bit ignore 
	           index := index + 1;
	        elsif(index = 9) then   -- stop bit 
	           if(PS2_DAT = '1') then    -- wait till stop bit = '1' is acquired
	              rdone <= '1';
	              index := -1;
	           end if;
	        end if;
	     end if;
	  end process receiver;
	  

   end architecture;
   