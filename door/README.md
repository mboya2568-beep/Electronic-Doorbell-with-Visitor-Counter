# Electronic Doorbell with Visitor Counter

## Overview

This project implements an electronic doorbell with a visitor counter using Verilog HDL.

Whenever a visitor presses the doorbell, the bell output is activated and the visitor counter increments by one.

## Features

* Electronic doorbell control
* Automatic visitor counting
* 8-bit visitor counter
* Counter range: 0–255
* Reset functionality
* Synthesizable Verilog code
* Testbench for simulation

## Inputs

| Signal     | Width | Description                 |
| ---------- | ----: | --------------------------- |
| `clk`      | 1 bit | System clock                |
| `reset`    | 1 bit | Resets the counter and bell |
| `doorbell` | 1 bit | Doorbell push-button input  |
| `visitor`  | 1 bit | Visitor detection input     |

## Outputs

| Signal          |  Width | Description                        |
| --------------- | -----: | ---------------------------------- |
| `bell`          |  1 bit | Activates when doorbell is pressed |
| `visitor_count` | 8 bits | Number of visitors detected        |

## Working Principle

1. Apply the clock signal.
2. Press the doorbell.
3. The `bell` output becomes HIGH.
4. When `visitor` is HIGH, the visitor counter increases by one.
5. The counter stores the number of visitors.
6. Applying `reset` clears the counter to zero.

## Files

* `doorbell_visitor_counter.v` — Main Verilog design
* `tb_doorbell_visitor_counter.v` — Testbench
* `README.md` — Project documentation

## Simulation

The design can be simulated using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado

## Expected Result

For three detected visitors, the final visitor count is:

```text
Visitor Count = 3
Bell = 0
```

When the doorbell is pressed:

```text
Bell = 1
```

## Applications

* Smart doorbell systems
* Home automation
* Visitor monitoring
* Digital counting systems
* FPGA-based security projects

## Conclusion

The Electronic Doorbell with Visitor Counter demonstrates the use of sequential logic, counters, reset logic, and digital inputs/outputs in Verilog HDL.
