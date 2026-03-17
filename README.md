# CUDA Programming Basics

This repository contains a simple CUDA example and related setup information to help you get started with GPU programming using NVIDIA CUDA.

---

## 📌 What is CUDA?

CUDA (Compute Unified Device Architecture) is a parallel computing platform and programming model developed by NVIDIA. It allows developers to write code that runs on NVIDIA GPUs (Graphics Processing Units) to accelerate compute-intensive tasks.

Key concepts:

- **Host vs Device**: "Host" refers to the CPU and system memory, while "Device" refers to the GPU and its memory.
- **Kernels**: Functions that run on the GPU and are executed by many parallel threads.
- **Threads, Blocks, and Grids**: A kernel launch defines a grid of blocks, and each block contains many threads. This hierarchy lets you scale parallel work across many GPU cores.
- **Memory types**: Global memory (slow, large), shared memory (fast, limited per block), and registers (fastest, per-thread).

---

## 🚀 Examples

This repo currently includes a basic CUDA example (more will be added over time):

- **`vector_add.cu`** — Adds two arrays element-wise using a GPU kernel.

### How to compile an example

On Windows with CUDA installed, use `nvcc` (replace `vector_add` with the target example name):

```bash
nvcc -o vector_add vector_add.cu
```

### How to run an example

```bash
./vector_add
```

> Tip: When more examples are added, the same compile/run pattern applies; just substitute the filename and output binary name.

---

## ✅ Prerequisites

- NVIDIA GPU (CUDA-capable)
- NVIDIA drivers installed
- CUDA Toolkit installed (includes `nvcc`)

---

## 🧠 Notes

- CUDA development is free; you only need the appropriate hardware.
- If you don’t have an NVIDIA GPU, you can still read and edit CUDA code, but you cannot run it locally.

---


