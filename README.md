# 🚀 RISC-Style MMU Design in Verilog (TLB + LRU + PTW)

## 📌 Overview

This project implements a **RISC-style Memory Management Unit (MMU)** in Verilog that performs **32-bit virtual to physical address translation** using a **2-way set-associative Translation Lookaside Buffer (TLB)** with an **LRU (Least Recently Used) replacement policy**.

It includes **ASID support, permission checking (R/W/X), page fault handling**, and a simplified **Page Table Walker (PTW)** — all verified using **Xilinx Vivado simulation**.

---

## 🧠 Key Features

* ✅ 32-bit Virtual → Physical Address Translation
* ✅ 4KB Page Size (12-bit Offset)
* ✅ 2-Way Set Associative TLB
* ✅ LRU Replacement Policy
* ✅ Address Space Identifiers (ASID)
* ✅ Permission Bits (Read / Write / Execute)
* ✅ Page Fault Detection
* ✅ Simplified Page Table Walker (PTW)
* ✅ Fully Verified using Vivado Simulation

---

## 🏗️ Architecture

```
Virtual Address (32-bit)
        ↓
Split → VPN (20-bit) + Offset (12-bit)
        ↓
Set Index (1-bit)
        ↓
TLB Lookup (2-Way Set Associative)
        ↓
 ┌───────────────┐
 │     HIT       │ → Physical Address
 └───────────────┘
        ↓
 ┌───────────────┐
 │     MISS      │ → Page Table Walker → TLB Refill (LRU)
 └───────────────┘
```

---

## 📁 Project Structure

```
MMU_Design_Verilog/
│── mmu_top.v        # Main MMU Design (TLB + PTW + LRU)
│── mmu_tb.v         # Testbench
│── README.md
│── .gitignore
│── requirements.txt
```

---

## ▶️ How to Run (Vivado)

1. Open **Xilinx Vivado**
2. Open Project → `MMU_Design_Verilog.xpr`
3. Navigate to:

   ```
   Flow Navigator → Simulation → Run Behavioral Simulation
   ```
4. Click:

   ```
   Run → Run All
   ```
5. Observe waveforms:

   * `vaddr` (Virtual Address)
   * `paddr` (Physical Address)
   * `valid`
   * `page_fault`
   * `prot_fault`

---

## 🧪 Test Cases Covered

| Test Case          | Description               |
| ------------------ | ------------------------- |
| ✅ TLB Miss         | First access triggers PTW |
| ✅ TLB Hit          | Cached translation used   |
| ✅ LRU Replacement  | Old entry replaced        |
| ✅ ASID Matching    | Context-aware lookup      |
| ✅ Page Fault       | Invalid page detection    |
| ✅ Permission Check | R/W/X validation          |

---

## 📊 Sample Output Behavior

* ✔ Successful translation → `valid = 1`
* ✔ Page fault → `page_fault = 1`
* ✔ Permission violation → `prot_fault = 1`

---

## 🛠️ Tools Used

* Verilog HDL
* Xilinx Vivado (Simulation & Waveform Analysis)

---

## 📈 Learning Outcomes

* Virtual Memory Architecture
* TLB Design & Optimization
* Cache Replacement Policies (LRU)
* Page Table Handling
* Hardware Verification using Simulation

---

## ⚠️ Notes

* Page Table is implemented as a **simplified internal memory model** (not AXI/BRAM)
* Initial `X` values in waveform are **normal simulation behavior**

---

## 🚀 Future Improvements

* 🔹 Add User/Supervisor Mode
* 🔹 AXI/BRAM-based Page Table Walker
* 🔹 SystemVerilog Assertions (Self-checking TB)
* 🔹 FPGA Deployment (Bitstream Generation)

---

## 👨‍💻 Author

**Yuva Karthikeswar Dadisetty**

---

## 🌟 Project Highlights

✔ Industry-relevant MMU design
✔ Clean modular RTL architecture
✔ Verified through simulation
✔ Strong resume & interview project

---

## ⭐ If you found this useful, give it a star!
