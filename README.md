# DAY 86 – ASYNCHRONOUS UP-DOWN COUNTER

## Description

Designed and implemented a 3-bit Asynchronous Up-Down Counter using Verilog HDL.

The counter supports both upward and downward binary counting. A direction control input selects the counting operation.

The design was verified using a Verilog testbench and simulated in Xilinx Vivado.

## Working Principle

An asynchronous up-down counter uses cascaded flip-flops. The first flip-flop receives the external clock, while subsequent flip-flops use clock transitions from the previous stages.

The direction control signal determines whether the counter counts upward or downward.

## Counting Sequences

### UP Counting

```text
000 → 001 → 010 → 011
100 → 101 → 110 → 111 → 000
```

### DOWN Counting

```text
111 → 110 → 101 → 100
011 → 010 → 001 → 000 → 111
```

## Design Specifications

- Number of Bits: 3
- Counter Type: Asynchronous Up-Down Counter
- Counting Modes: Up and Down
- Direction Control: UP/DOWN
- Flip-Flops: Toggling Flip-Flops
- HDL: Verilog
- Simulation Tool: Xilinx Vivado

## Observation

- The counter counts upward when the direction control selects UP mode.
- The counter counts downward when the direction control selects DOWN mode.
- The flip-flops operate in a cascaded asynchronous configuration.
- The counter cycles through all eight binary states.

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

## Learning Outcomes

- Understood asynchronous up-down counter operation.
- Learned how to select counting direction.
- Practiced cascading flip-flops.
- Strengthened understanding of binary up and down counting.
- Analyzed counter behavior through simulation waveforms.

## Conclusion

Successfully designed and simulated an asynchronous up-down counter using Verilog HDL. This experiment improved my understanding of sequential circuit design and asynchronous counter operation.
