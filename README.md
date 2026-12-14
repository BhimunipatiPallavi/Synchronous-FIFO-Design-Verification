
# Synchronous FIFO Design and Verification

## Project Overview
A parameterized Synchronous FIFO (First-In First-Out) designed using Verilog HDL.

## Objectives
- Understand FIFO architecture.
- Implement read and write operations.
- Design read and write pointers.
- Generate Full and Empty flags.
- Verify FIFO using a testbench.

## Technologies Used
- Verilog HDL
- RTL Design
- Icarus Verilog
- GTKWave

## Features
- Parameterized data width and depth.
- Read and write operations.
- Full and Empty flag generation.
- Pointer wrap-around.
- Reset functionality.

## Test Scenarios
1. Reset operation.
2. Write data into FIFO.
3. Read data from FIFO.
4. Check Full condition.
5. Check Empty condition.

## Simulation

Compile the Verilog files using Icarus Verilog:

```bash
iverilog -g2012 -o fifo_sim synchronous_fifo.v synchronous_fifo_tb.v
```

Run the simulation:

```bash
vvp fifo_sim
```

## Learning Outcomes
- RTL Design fundamentals.
- FIFO architecture.
- Verilog coding.
- Functional verification concepts.

## Project Files
- `synchronous_fifo.v` - FIFO RTL design.
- `synchronous_fifo_tb.v` - FIFO testbench.
- `Synchronous-FIFO-Simulation-Guide.md` - Simulation guide.
