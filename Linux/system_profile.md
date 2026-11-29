# System Profile — Q1 (CO1)

| Component | Specification |
| :--- | :--- |
| **OS & Kernel** | $(uname -srm) |
| **User & Host** | $(whoami)@$(hostname) |
| **CPU** | $(lscpu | grep 'Model name' | sed 's/Model name:[[:space:]]*//') ($(nproc) cores) |
| **Memory** | $(free -h | awk '/^Mem:/ {print $2}') total |
| **Disk** | $(df -h / | awk 'NR==2 {print $2 " total, " $4 " available"}') |

## Binary Conversions
- **Decimal `75` to Binary:** `1001011` ($64 + 8 + 2 + 1 = 75$)
- **Binary `110101` to Decimal:** `53` ($32 + 16 + 4 + 1 = 53$)
- **Why computers use binary:** Digital circuits use two stable voltage states (ON = `1`, OFF = `0`), making binary reliable and noise-resistant for hardware logic.
