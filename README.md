# 🚀 UART to AXI Bridge using Asynchronous FIFO

A hardware bridge designed in **Verilog HDL** that enables reliable communication between a **low-speed UART interface** and a **high-speed AXI bus**. The design employs an **Asynchronous FIFO** for Clock Domain Crossing (CDC), allowing data transfer between independent UART and AXI clock domains while ensuring data integrity.

---

## 📌 Project Overview

This project implements a UART-to-AXI bridge that receives serial UART data, stores it in an asynchronous FIFO, and transfers the data to an AXI Master Write interface. The bridge supports burst-based AXI transactions, parameterized addressing, and robust CDC techniques for reliable operation across different clock domains.

---

## ✨ Key Features

- UART Receiver with serial data capture
- Parity error detection for received UART frames
- Asynchronous FIFO for Clock Domain Crossing (CDC)
- Gray-code based read/write pointers
- Dual-flop synchronizers for metastability protection
- FIFO Full and Empty flag generation
- AXI Master Write Channel implementation
- Parameterized AXI address generation
- Support for Incremental Burst transfers
- Support for Wrapping Burst transfers
- 8-bit UART data packing into 32-bit AXI write data
- Modular RTL implementation in Verilog HDL
- Functional verification using a custom Verilog testbench

---

## 🛠 Tools & Technologies

- **Verilog HDL**
- **Xilinx Vivado**
- **RTL Simulation**
- **Waveform Analysis**
- **AXI4 Protocol**
- **UART Protocol**

---

## 🔬 Functional Verification

A custom Verilog testbench was developed to verify the functionality of the complete bridge.

### Verification Highlights

- UART serial data reception
- Parity error detection
- Asynchronous FIFO write and read operations
- Gray-code pointer synchronization across clock domains
- FIFO Full and Empty flag verification
- AXI write address generation
- Incremental and Wrapping burst transfers
- UART byte packing into 32-bit AXI write data
- AXI handshaking and write response validation

---

## 📈 Simulation Results

The simulation verifies the complete data transfer path from UART reception to AXI write transactions.

### Waveform Highlights

- UART bytes received and stored in the Asynchronous FIFO
- FIFO read pointer movement and data extraction
- AXI write address progression during burst transfers
- 32-bit WDATA generation from packed UART bytes
- Correct AXI handshake signals (**AWVALID**, **AWREADY**, **WVALID**, **WREADY**, **BREADY**, **BVALID**, and **WLAST**)
- Successful Incremental and Wrapping Burst transactions
  
---

  **Figure 1: UART Reception, Asynchronous FIFO Operation, and AXI Burst Write Waveforms**
  
  <img width="1896" height="721" alt="Screenshot 2026-04-27 074152" src="https://github.com/user-attachments/assets/c8c4c7fb-4322-4e4c-8c34-57848ba76ac8" />

---

  **Figure 2: AXI Wrapping Burst Transfer with Address Wrap-Around**
  
  <img width="1907" height="852" alt="Screenshot 2026-04-27 074701" src="https://github.com/user-attachments/assets/6b40ac78-ef12-44ee-b24e-5f345d16b8e6" />

---

  **Figure 3: Simulation Waveforms Verifying AXI Burst Write Transactions and FIFO Data Transfer**
  
  <img width="1906" height="846" alt="Screenshot 2026-04-27 074357" src="https://github.com/user-attachments/assets/17eb2a50-79df-48f9-89f1-f2fb6bb0598d" />

---

## 📚 Learning Outcomes

This project provided hands-on experience in:

- RTL Design using Verilog HDL
- Clock Domain Crossing (CDC)
- Asynchronous FIFO Design
- Gray-Code Pointer Synchronization
- Metastability Mitigation Techniques
- UART Protocol Implementation
- AXI4 Master Write Protocol
- Burst-Based Memory Transactions
- RTL Simulation and Functional Verification
- Modular Hardware Design Methodology
