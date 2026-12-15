DIGITAL DATA INTEGRITY MONITOR - NEXYS A7-100T

Design source: data_integrity_monitor.v
Simulation source: tb_data_integrity_monitor.v
Constraints: nexys_a7_100t.xdc

Vivado procedure:
1. Create an RTL Project named data_integrity_monitor in a new folder.
2. Select the Nexys A7-100T board if available, or the correct FPGA part
   xc7a100tcsg324-1 for that board.
3. Add data_integrity_monitor.v as a Design Source and set it as top.
4. Add tb_data_integrity_monitor.v as a Simulation Source.
5. Add nexys_a7_100t.xdc as a Constraints file.
6. Run Behavioral Simulation, then Run All (2610 ns total).
   Expected console: PASS: 261 checks (5 demonstration + 256 exhaustive).
   Zoom to 0-50 ns to capture the five demonstration cases.
7. Run Synthesis, Run Implementation, Generate Bitstream.
8. Connect and power the FPGA with its USB-JTAG connection.
   Open Hardware Manager > Open Target > Auto Connect > Program Device.
9. Verify these input/output cases on the physical board.

Original = SW3..SW0; received = SW7..SW4.
LD3..LD0 show the differing bit positions.
LD6..LD4 display the count in binary.
LD7 indicates matching data, LD8 differing data.

Original | Received | LD3..LD0 | LD6..LD4 | LD7 | LD8
0000     | 0000     | 0000     | 000      | ON  | OFF
1010     | 1010     | 0000     | 000      | ON  | OFF
1010     | 1000     | 0010     | 001      | OFF | ON
1010     | 0110     | 1100     | 010      | OFF | ON
1010     | 0101     | 1111     | 100      | OFF | ON

A logic 1 means switch ON or LED ON. Binary groups are listed MSB first.
No clock is needed because all logic is combinational.

Capture YOUR Vivado result screenshots and YOUR board photos; do not label
expected results as actual hardware observations until tested.

Pin reference:
https://github.com/Digilent/Nexys-A7-100T-OOB/blob/master/src/constraints/Nexys-A7-100T-Master.xdc
