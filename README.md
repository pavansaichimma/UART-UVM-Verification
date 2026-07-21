# UART-UVM-Verification
UART (Universal Asynchronous Receiver Transmitter) Controller RTL Design and UVM-Based Verification Environment using SystemVerilog.

# UART Controller Verification using SystemVerilog and UVM

## Overview

This project verifies a synthesizable UART Controller using the Universal Verification Methodology (UVM).

The DUT supports:

• UART Transmitter
• UART Receiver
• Baud Rate Generator
• Loopback Verification

The verification environment is developed completely in SystemVerilog UVM.

---

## Features

✔ Randomized stimulus generation

✔ Driver

✔ Monitor

✔ Sequencer

✔ Scoreboard

✔ Functional Coverage

✔ Assertions

✔ Loopback verification

✔ Self-checking testbench

---

## Tools

Siemens QuestaSim 2024.1

SystemVerilog

UVM-1.1d

---

## DUT Configuration

Clock : 25 MHz

Baud Rate : 115200

Oversampling : 16×

Data Bits : 8

Parity : None

Stop Bits : 1

---

## How to Compile

vlib work

vlog rtl/*.v

vlog tb/*.sv

vsim work.testbench

run -all

---

## Verification Components

Sequence

Sequencer

Driver

Monitor

Agent

Environment

Scoreboard

Coverage

Assertions

Test

---

## Sample Results

Coverage : 100%

Random Transactions : 1000

Assertions : PASS

Scoreboard : PASS

Simulation Status : PASS

---

