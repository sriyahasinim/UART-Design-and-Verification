# UART Design and Verification using Verilog and SystemVerilog

## 1. Project Overview

This project implements an 8-bit UART (Universal Asynchronous Receiver/Transmitter) using Verilog HDL and verifies its functionality using a modular SystemVerilog testbench.

The project includes UART transmission, reception, baud rate generation, and functional loopback verification.

## 2. Design Architecture

The UART design consists of:

- Baud Rate Generator
- UART Transmitter
- UART Receiver
- UART Top Module

## 3. RTL Design Features

- 8-bit data transmission
- Serial communication
- Start bit and stop bit handling
- LSB-first data transmission
- Baud rate generation
- UART loopback connection

## 4. Verification Environment

A modular SystemVerilog testbench was developed with the following components:

| Component | Responsibility |
|---|---|
| Generator | Generates test data |
| Driver | Applies data to the DUT |
| Monitor | Observes received data |
| Reference Model | Generates expected data |
| Scoreboard | Compares expected and actual data |

## 5. Test Scenarios

The following six data patterns were tested:

| Test Case | Input Data |
|---|---|
| 1 | 8'h41 |
| 2 | 8'h55 |
| 3 | 8'hA3 |
| 4 | 8'hF0 |
| 5 | 8'h0F |
| 6 | 8'hAA |

## 6. Simulation Results

- Simulator: ModelSim Intel FPGA Edition 2020.1
- RTL compilation: Successful
- Verification test cases: 6
- Passed: 6
- Failed: 0

All six loopback test cases passed the scoreboard comparison.

## 7. Tools and Technologies

- Verilog HDL
- SystemVerilog
- ModelSim Intel FPGA Edition 2020.1
- Notepad

## 8. Project Structure

```text
UART-Design-and-Verification/
|
|-- RTL/
|   |-- baud_rate_generator.v
|   |-- transmitter.v
|   |-- receiver.v
|   |-- uart_top.v
|
|-- Verification/
|   |-- uart_verification_tb.sv
|   |-- uart_generator.sv
|   |-- uart_driver.sv
|   |-- uart_monitor.sv
|   |-- uart_reference_model.sv
|   |-- uart_scoreboard.sv
|
|-- Simulation_Results/
|   |-- 01_RTL_Waveform.png
|   |-- 02_Verification_Waveform.png
|   |-- 03_Initial_Loopback_Output.png
|   |-- 04_Final_Verification_Results.png
|
|-- README.md
|-- .gitignore
```

## 9. How to Run the Simulation

Compile the RTL files:

```tcl
vlog RTL/baud_rate_generator.v
vlog RTL/transmitter.v
vlog RTL/receiver.v
vlog RTL/uart_top.v
```

Compile the verification testbench:

```tcl
vlog -sv +incdir+Verification Verification/uart_verification_tb.sv
```

Run the simulation:

```tcl
vsim work.uart_verification_tb
add wave -r *
run -all
```

## 10. Future Improvements

- Back-to-back transmission testing
- Reset during transmission
- Invalid stop-bit testing
- Additional corner-case verification
- Independent UART protocol reference model

## Author

BTech Electronics and Communication Engineering  
Interested in VLSI Design, RTL Design and Design Verification.