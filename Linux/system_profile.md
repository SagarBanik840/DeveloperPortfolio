# Workstation System Profile & Binary Number Representation

- **Student:** Sagar Banik (Roll No: `2601060038`)
- **Programme:** BCA (Artificial Intelligence & Data Science) — Semester 1, Section C
- **Course:** Computer Fundamentals & Career Pathways (`CSE103`) — K.R. Mangalam University, Gurugram
- **Captured Using:** `lscpu`, `free -h`, `lsblk`, and `uname -a`

---

## Hardware & OS Specifications

| Component | Specification |
|-----------|---------------|
| CPU Model Name & Cores | AMD Ryzen 7 7445HS w/ Radeon 740M Graphics — 6 physical cores / 12 logical threads (`x86_64`) |
| Total RAM & Available RAM | Total: `14Gi` OS-addressable (16 GB DDR5 SODIMM physical) / Available: `7.9Gi` |
| Primary Storage Size & Type | `476.9G` NVMe SSD (`nvme0n1` — SK hynix PVC10 HFS512GEM9X173N; Linux Btrfs root `nvme0n1p6`: `98G`) |
| Operating System & Kernel Version | CachyOS Linux — Kernel `7.3.7-2-cachyos` (`#1 SMP PREEMPT_DYNAMIC`, `x86_64 GNU/Linux`) |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record each integer quotient and remainder until the quotient reaches `0`:

```text
75 ÷ 2 = 37  remainder 1   (Least Significant Bit — LSB)
37 ÷ 2 = 18  remainder 1
18 ÷ 2 =  9  remainder 0
 9 ÷ 2 =  4  remainder 1
 4 ÷ 2 =  2  remainder 0
 2 ÷ 2 =  1  remainder 0
 1 ÷ 2 =  0  remainder 1   (Most Significant Bit — MSB)
```

Reading the remainders from **bottom to top** (MSB → LSB):

**`75₁₀ = 1001011₂`**

### 2. Binary `110101` to Decimal (Positional Weight Method)

Each bit is multiplied by its positional power of `2` from right (`2⁰`) to left (`2⁵`):

| Bit Position | 5 | 4 | 3 | 2 | 1 | 0 |
|--------------|---|---|---|---|---|---|
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Positional Weight** | `2⁵ = 32` | `2⁴ = 16` | `2³ = 8` | `2² = 4` | `2¹ = 2` | `2⁰ = 1` |
| **Contribution** | `32` | `16` | `0` | `4` | `0` | `1` |

```text
(1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
= (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)
= 32 + 16 + 0 + 4 + 0 + 1
= 53
```

**`110101₂ = 53₁₀`**

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital logic circuits operate reliably using two distinct voltage states—on (`1`) and off (`0`)—which maximizes hardware speed and resilience against electrical noise.

---

## Captured Command Outputs

Full terminal output from `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h` is stored in [`commands_output.txt`](./commands_output.txt).
