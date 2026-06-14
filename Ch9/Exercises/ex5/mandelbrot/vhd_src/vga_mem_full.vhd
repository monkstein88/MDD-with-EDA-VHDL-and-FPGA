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
    LIBRARY IEEE;
       USE IEEE.std_logic_1164.all;
       USE IEEE.numeric_std.all; 
    ENTITY vga_mem_full IS
       GENERIC(
          EXT_CLK_FREQ   : natural := 50_000_000;
 	      EXT_CLK_PERIOD : time    := 20.0000 ns;
 	      VGA_WIDTH      : natural := 640;
 	      VGA_HEIGHT     : natural := 480);
       PORT(
          CLOCK     : IN      STD_LOGIC; 
          RESET     : IN      STD_LOGIC;
          PCLOCK    : BUFFER  STD_LOGIC;
          MCLOCK    : BUFFER  STD_LOGIC;
          MEM_ADDR  : IN      STD_LOGIC_VECTOR(18 downto 0);
          MEM_IN    : IN      STD_LOGIC_VECTOR(7 downto 0);
          MEM_WR    : IN      STD_LOGIC;
          MOUSE_X   : IN      UNSIGNED(9 downto 0);
          MOUSE_Y   : IN      UNSIGNED(9 downto 0);
          VGA_HS    : OUT     STD_LOGIC;
          VGA_VS    : OUT     STD_LOGIC;
          VGA_R     : OUT     STD_LOGIC_VECTOR(7 downto 0); 
          VGA_G     : OUT     STD_LOGIC_VECTOR(7 downto 0); 
          VGA_B     : OUT     STD_LOGIC_VECTOR(7 downto 0); 
          VGA_BLANK : BUFFER  STD_LOGIC);
   END ENTITY;

   ARCHITECTURE DE10_STANDARD OF vga_mem_full IS 
      signal hs1, hs2, hs3, vs1, vs2, vs3 : std_logic;
      signal b1, b2, c1, cursor, x9       : std_logic;
      signal Q1, Q2, Q                    : std_logic_vector(7 downto 0);
      signal X                            : unsigned(9 downto 0);
      signal Y                            : unsigned(8 downto 0);
	  
	  function To_Std_Logic(L: BOOLEAN) return std_logic is
      begin
        if L then
           return('1');
        else
           return('0');
        end if;
      end function To_Std_Logic;
	  
	  component vga_pll
	  port (
		refclk   : in  std_logic := '0'; --  refclk.clk
		rst      : in  std_logic := '0'; --   reset.reset
		outclk_0 : out std_logic;        -- outclk0.clk
		outclk_1 : out std_logic         -- outclk1.clk
	  );
	  end component;
	  
   BEGIN 
      -- Instantiate the Video RAM - 256KB component, responsible for screen pixels from X: 0 to 511 and Y: 0 to 479
      Video_RAM_256K: ENTITY work.vga_vram_256K PORT MAP(
         rdclock => PCLOCK,
         rdaddress => std_logic_vector(Y & X(8 downto 0)), 
         wrclock => MCLOCK, 
         wraddress => MEM_ADDR(18 downto 10) & MEM_ADDR(8 downto 0),
         data => MEM_IN,  -- (ref. "wrdata")
         wren => MEM_WR and not MEM_ADDR(9),
         q => Q1
      );
     -- Instantiate the Video RAM - 64K component, responsible for screen pixels from X: 512 to 639 and Y: 0 to 479
      Video_RAM_64K: ENTITY work.vga_vram_64K PORT MAP(
         rdclock => PCLOCK,
         rdaddress => std_logic_vector(Y & X(6 downto 0)), 
         wrclock => MCLOCK, 
         wraddress => MEM_ADDR(18 downto 10) & MEM_ADDR(6 downto 0),
         data => MEM_IN, -- (ref. "wrdata")
         wren => MEM_WR and To_Std_Logic(MEM_ADDR(9 downto 7) = "100"),
         q => Q2
      );
    -- Take care of the VGA displayed pixels depending on the blanking, also , with cursor (color) superimposed/overlayed over pixel data (depending on whether the cursor position matches):
    VGA_R <= (7 downto 0 => cursor) xor (Q(7 downto 5) & Q(7 downto 5) & "00") WHEN (VGA_BLANK = '1') ELSE (others => '0') ;  -- overleay the cursor over -- On DE1-SoC and DE10-Standard the VGA_R color depth is 8-bit
    VGA_G <= (7 downto 0 => cursor) xor (Q(4 downto 2) & Q(4 downto 2) & "00") WHEN (VGA_BLANK = '1') ELSE (others => '0') ;  -- overleay the cursor over -- On DE1-SoC and DE10-Standard the VGA_G color depth is 8-bit
    VGA_B <= (7 downto 0 => cursor) xor (Q(1 downto 0) & Q(1 downto 0) & Q(1 downto 0) &"00") WHEN (VGA_BLANK = '1') ELSE (others => '0') ; -- overleay the cursor over -- On DE1-SoC and DE10-Standard the VGA_B color depth is 8-bit


 Timing_Circuit : PROCESS(RESET, PCLOCK) IS 
         variable hcount : integer range 0 to 800; -- |      c      |       d       |        a      |       b      |
                                                   -- |0         639|640         655|656         751|752        799|
         variable vcount : integer range 0 to 525; -- |      vc     |      vd       |       va      |      vb      |
                                                   -- |0         479|480         489|490         491|492        524| 
 BEGIN                                        
         IF(RESET = '1') THEN                      
            hcount := 0;
            vcount := 0;
            VGA_HS <= '1';
            VGA_VS <= '1';
            VGA_BLANK <= '0';
         ELSIF(RISING_EDGE(PCLOCK)) THEN 
             -- Counting process for "hcount" and "vcount": 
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

             -- Handling of the current "X" and "Y" screen coordinates/indexes: 
             If( (hcount >= 0 and hcount <= VGA_WIDTH-1) and (vcount >= 0 and vcount <= VGA_HEIGHT-1) ) Then 
                X <= to_unsigned(hcount, X'LENGTH); -- 10 bit length
                Y <= to_unsigned(vcount, Y'LENGTH); --  9 bit length
                b1 <= '1'; -- don't blank the screen when in the zone - allow the display to show pixels
             Else 
                b1 <= '0'; -- blank the screen when not in range 
             End If;
             x9 <= X(9); -- delay for 1 pclock cycle
             VGA_BLANK <= b2; b2 <= b1; -- Delay for 2 pclock cycles 
             
             -- Handle the "VGA_HS" signal:
             If(hcount = 656)then 
		        hs1 <= '0';  
		     ElsIf(hcount = 752)then 
		        hs1 <= '1';
		     End If;
		     VGA_HS <= hs3; hs3 <= hs2; hs2 <= hs1; -- Delay for 3 pclock cycles 

             -- Handle the "VGA_VS" signal:
             if(vcount = 490)then 
		        vs1 <= '0';  
		     elsif(vcount = 492)then 
		        vs1 <= '1';
		     end if;
		     VGA_VS <= vs3; vs3 <= vs2; vs2 <= vs1; -- Delay for 3 pclock cycles 
             
             -- Check/Compare whether the current pixel coordinate (its X and Y) that is to be displayed on the VGA , matches with any of the pixels of the mouse cursor.  
            if( 
			    ((y = mouse_y)                 and (x = mouse_x)  ) OR 
                ((y = to_integer(mouse_y) - 4) and (x = mouse_x)  ) OR  
                ((y = to_integer(mouse_y) - 3) and ((x = to_integer(mouse_x) - 1) or (x = mouse_x + 1)) ) OR
                ((y = to_integer(mouse_y) - 2) and ((x = to_integer(mouse_x) - 2) or (x = mouse_x + 2)) ) OR
                ((y = to_integer(mouse_y) - 1) and ((x = to_integer(mouse_x) - 3) or (x = mouse_x + 3)) ) OR
                ((y =            mouse_y     ) and ((x = to_integer(mouse_x) - 4) or (x = mouse_x + 4)) ) OR
                ((y =            mouse_y  + 1) and ((x = to_integer(mouse_x) - 3) or (x = mouse_x + 3)) ) OR
                ((y =            mouse_y  + 2) and ((x = to_integer(mouse_x) - 2) or (x = mouse_x + 2)) ) OR
                ((y =            mouse_y  + 3) and ((x = to_integer(mouse_x) - 1) or (x = mouse_x + 1)) ) OR
                ((y =            mouse_y  + 4) and (x = mouse_x) )
               ) then 
                c1 <= '1'; 
             else
                c1 <= '0';
             end if;
             cursor <= c1; -- Dealy for 1 pclock cycle 
             
             -- Handle the MUX which selects which signals will drive (source) to "Q"
             If(x9 = '0') Then -- depending on the LSb given by the Timing_Circuit :
                Q <= Q1; -- access/read from 256KB VRAM
             Else
                Q <= Q2; -- access/read from 64KB VRAM
             End if;
         END IF; 
  END PROCESS;

   ----------------------------------------------------
   PLL : COMPONENT vga_pll 
   PORT MAP(
      refclk    => CLOCK,          -- expected input clock: 50 [MHz] 
      rst       => RESET,           
      outclk_0  => PCLOCK,         -- output clock: 25.197 [MHz];
	  outclk_1  => MCLOCK         -- output clock: 100.7936 [MHz];
   );

   END ARCHITECTURE;
