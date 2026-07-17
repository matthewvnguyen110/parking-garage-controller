# Parking Garage Controller (Verilog)

A finite state machine (FSM) based parking garage controller implemented in Verilog. This project simulates a parking garage that tracks the number of cars, controls entry and exit gates, and monitors garage capacity.

---

## Project Overview

This controller manages a parking garage with a configurable maximum capacity. It accepts entry and exit requests, updates the number of parked cars, and indicates whether the garage is full or empty.

Features include:

- Configurable garage capacity
- Entry and exit gate control
- Car counting
- Available parking space calculation
- Full and empty status flags
- Simultaneous entry and exit handling
- Comprehensive Verilog testbench
- Waveform verification using EPWave

---

## Module Interface

### Inputs

| Signal | Description |
|---------|-------------|
| `clk` | System clock |
| `reset` | Active-high synchronous reset |
| `car_enter` | Requests a car to enter the garage |
| `car_exit` | Requests a car to exit the garage |

---

### Outputs

| Signal | Description |
|---------|-------------|
| `entry_gate_open` | Opens the entry gate |
| `exit_gate_open` | Opens the exit gate |
| `garage_full` | High when the garage reaches maximum capacity |
| `garage_empty` | High when no cars are in the garage |
| `car_count[3:0]` | Current number of cars inside |
| `available_spaces[3:0]` | Remaining parking spaces |
| `state[1:0]` | Current FSM state |

---

## Finite State Machine

The controller uses four states:

| State | Function |
|-------|----------|
| `IDLE` | Waits for an entry or exit request |
| `ENTRY_OPEN` | Opens the entry gate and increments the car count |
| `EXIT_OPEN` | Opens the exit gate and decrements the car count |
| `BOTH_OPEN` | Opens both gates simultaneously while maintaining the current car count |

---

## Internal Design

The design contains:

- 4-state finite state machine
- Car counter
- Capacity comparison logic
- Entry gate controller
- Exit gate controller
- Available space calculation
- Full and empty detection logic

The garage capacity is configurable using:

```verilog
parameter CAPACITY = 8;
```

Status outputs are generated using combinational logic:

```verilog
garage_full      = (car_count == CAPACITY);
garage_empty     = (car_count == 0);
available_spaces = CAPACITY - car_count;
```

---

## Testbench

The testbench verifies the following scenarios:

- Reset operation
- Entry request
- Exit request
- Multiple consecutive entries
- Multiple consecutive exits
- Simultaneous entry and exit
- Filling the garage to capacity
- Attempting entry while full
- Attempting exit while empty
- Recovery after reset

---

## Simulation Waveform

![Parking Garage Waveform](images/parking_garage_waveform.png)

The waveform demonstrates:

- Correct FSM transitions
- Proper gate operation
- Accurate vehicle counting
- Available space updates
- Full and empty flag behavior
- Simultaneous entry and exit handling

---

## Project Structure

```
parking-garage-controller/
│
├── README.md
├── src/
│   └── parking_garage.v
│
├── tb/
│   └── parking_garage_tb.v
│
├── images/
│   └── parking_garage_waveform.png
│
└── docs/
```

---

## Concepts Demonstrated

- Finite State Machines (FSMs)
- Sequential Logic
- Digital Counters
- Resource Management
- Parameterized Verilog Design
- Combinational Logic
- Testbench Development
- Waveform Verification
- FPGA Digital System Design

---

## Skills Practiced

- Designing synchronous digital controllers
- Building finite state machines
- Managing shared hardware resources
- Writing reusable Verilog modules
- Creating verification testbenches
- Debugging with waveform analysis
- Implementing parameterized hardware designs

---

## Possible Improvements

Future enhancements could include:

- Gate timer to keep gates open for multiple clock cycles
- Vehicle sensors for entry and exit confirmation
- Multiple parking levels
- Parking reservation support
- Priority access for emergency vehicles
- Seven-segment display showing available spaces
- Ticket validation system

---

## Author

**Matthew Nguyen**

Summer 2026 FPGA Design Portfolio