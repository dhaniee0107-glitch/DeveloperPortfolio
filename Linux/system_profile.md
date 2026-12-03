# System profile

Measured in Ubuntu 26.04.1 LTS running under Windows Subsystem for Linux 2.

| Component | Specification |
|---|---|
| CPU | AMD Ryzen 7 7445HS with Radeon 740M Graphics, 6 cores and 12 logical CPUs |
| RAM | 7.4 GiB total and 6.5 GiB available at capture |
| Storage | 512 GB SK hynix PVC10 NVMe SSD on the Windows host. Ubuntu sees a 1 TiB virtual root disk at /dev/sdd. |
| OS and kernel | Ubuntu 26.04.1 LTS, kernel 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011₂**.

For **110101₂**, the positional weights give 1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰ = 32 + 16 + 0 + 4 + 0 + 1 = **53**.

Computers use binary because electronic circuits can reliably distinguish two states.
