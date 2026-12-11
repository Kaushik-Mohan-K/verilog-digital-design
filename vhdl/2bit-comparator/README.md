# 2-Bit Equality Comparator (VHDL)

2-bit equality comparator (`comparator2`) with `A` and `B` vector inputs and `Equals` output simulated using GHDL on EDA Playground.

## Behavior & Files
- `AAC2M1P1.vhd` — `comparator2` entity and behavioral architecture (`Equals <= '1'` when `A = B`, else `'0'`).
- `AAC2M1P1_tb.vhdp` — Testbench driving input vectors from `vectorh.out` and generating `myvectorh.out`.
- `vectorh.out` — Input stimulus vector file.

## Verification
Simulated in EDA Playground (`AAC2M1P1` Week 1 assignment) with `myvectorh.out` verified from the simulation run.
