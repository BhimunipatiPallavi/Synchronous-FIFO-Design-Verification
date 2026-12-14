
# Synchronous FIFO Simulation Guide

## 1. Requirements

To simulate this project, install:

- Icarus Verilog
- GTKWave (optional, for waveform viewing)

## 2. Project Files

The following files are available in the repository root directory:

- `synchronous_fifo.v`
- `synchronous_fifo_tb.v`
- `README.md`

## 3. Compile the Design and Testbench

Open a terminal in the project root directory and run:

```bash
iverilog -g2012 -o fifo_sim synchronous_fifo.v synchronous_fifo_tb.v
```

## 4. Run the Simulation

Run the compiled simulation:

```bash
vvp fifo_sim
```

## 5. Expected Output

If all basic testbench checks pass, the expected message is:

```text
TEST PASSED: all basic FIFO checks passed.
```

This is expected output, not confirmation that the simulation has already been executed.

## 6. Waveform Viewing

The testbench generates a waveform file named:

`fifo_waveform.vcd`

If the simulation creates this file, open it using GTKWave to inspect the signals.

## 7. Signals to Observe

- clk - Clock signal
- rst_n - Active-low reset
- wr_en - Write enable
- rd_en - Read enable
- din - Input data
- dout - Output data
- full - FIFO full status
- empty - FIFO empty status
