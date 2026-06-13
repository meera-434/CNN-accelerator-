# CNN-accelerator-
This project aims to design and implement a hardware accelerator for Convolutional Neural Networks (CNNs) using Verilog HDL. The objective is to improve inference speed and energy efficiency by executing convolution operations directly in hardware.  The accelerator is currently under active development.


Current Status(Work in Progress)

Completed:

CNN architecture study
Convolution operation analysis
Hardware architecture planning
Initial RTL design of processing modules

In Progress:

MAC (Multiply-Accumulate) unit implementation
Convolution engine design
Memory and dataflow optimization
Simulation and verification

Planned:

Pooling layer support
Activation function implementation (ReLU)
FPGA deployment
Performance benchmarking
Project Goals
Implement CNN computations in hardware
Reduce inference latency compared to software execution
Explore parallel processing architectures
Gain experience in digital design and hardware acceleration
Proposed Architecture

Input Feature Map
↓
Convolution Engine
↓
Activation (ReLU)
↓
Pooling
↓
Output Feature Map

Key Components:

Processing Elements (PEs)
MAC Units
Line Buffers
Controller FSM
On-chip Memory Interface
Tools & Technologies
Verilog HDL
ModelSim / Vivado Simulator
FPGA Development Tools
Git & GitHub
