# AdventOfCode.jl

[![Julia 1.14.0-rc2](https://img.shields.io/badge/Julia-1.14.0--rc2-9558B2?style=flat&logo=Julia&logoColor=white)](https://julialang.org/)
[![Total: 127](https://img.shields.io/badge/🎄AoC-⭐127-forestgreen?labelColor=darkred)](https://adventofcode.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Code Style: Blue](https://img.shields.io/badge/code%20style-blue-4495d1.svg)](https://github.com/invenia/BlueStyle)
[![ColPrac: Contributor's Guide on Collaborative Practices for Community Packages](https://img.shields.io/badge/ColPrac-Contributor's%20Guide-blueviolet)](https://github.com/SciML/ColPrac)
[![Badge](https://hitscounter.dev/api/hit?url=https%3A%2F%2Fgithub.com%2FTitas22%2FAdventOfCode.jl&label=Hits&icon=github&color=%2320c997&message=&style=flat&tz=UTC)](https://hitscounter.dev/)
![Repo Size](https://img.shields.io/github/repo-size/Titas22/AdventOfCode.jl)

My [Advent of Code](https://adventofcode.com/) submissions in [Julia](https://julialang.org/).

## Running

```Julia
include("./scripts/init.jl") # Run once to set up and activate the environment

include("./src/AoC_2026/AoC_2026_xx.jl") # use to run & re-run the actual script

# Benchmarking - median times taken
@benchmark (part1, part2) = AoC_2026_xx.solve(use_input_cache=false) # Full benchmark including parsing the file
@benchmark (part1, part2) = AoC_2026_xx.solve(use_input_cache=true) # Algo only benchmark (cached inputs)

# For profiling
@profview for _ in 1:1000; AoC_2026_xx.solve(use_input_cache=true); end
```

## Summary

![10/24](https://img.shields.io/badge/🎄2026-⭐10/24-royalblue?labelColor=darkred)
![Runtime: 2.379ms](https://img.shields.io/badge/Total%20Run%20Time-2.379%20ms-purple)
![Memory: 0.695MiB](https://img.shields.io/badge/Total%20Memory-0.695%20MiB-blue)

| Day | Problem | Total Time | Time (algo) | Total Memory | Memory (algo) | Source |
| ----: | :----------------: | :-----: | :------------: | :-----: | :------------: | :------: |
| 01 | [Dusty Shed](https://adventofcode.com/2026/day/1) | 151.750 μs | 52.500 μs | 168.58 KiB | 158.35 KiB | [:white_check_mark:](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2026/AoC_2026_01.jl) |
| 02 | [Fulminating Farmland](https://adventofcode.com/2026/day/2) | 97.800 μs | 15.900 μs | 16.58 KiB | 14.08 KiB | [:white_check_mark:](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2026/AoC_2026_02.jl) |
| 03 | [Foggy Forest](https://adventofcode.com/2026/day/3) | 1.091 ms | 1.020 ms | 118.38 KiB | 98.04 KiB | [:white_check_mark:](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2026/AoC_2026_03.jl) |
| 04 | [Perilous Pier](https://adventofcode.com/2026/day/4) | 461.200 μs | 330.600 μs | 239.66 KiB | 211.69 kiB | [:white_check_mark:](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2026/AoC_2026_04.jl) |
| 05 | [Rhythmic Factory](https://adventofcode.com/2026/day/5) | 576.500 μs | 439.400 μs | 168.62  KiB | 167.96 KiB | [:white_check_mark:](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2026/AoC_2026_05.jl) |
| 06 | [Obscured Airfield](https://adventofcode.com/2026/day/6) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 07 | [Lava Flows](https://adventofcode.com/2026/day/7) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 08 | [Word Pass](https://adventofcode.com/2026/day/8) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 09 | [Peaceful Parlor](https://adventofcode.com/2026/day/9) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 10 | [Icy Expanse](https://adventofcode.com/2026/day/10) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 11 | [Sprawling Warehouse](https://adventofcode.com/2026/day/11) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |
| 12 | [Unfathomable Workshop](https://adventofcode.com/2026/day/12) | - s | - s | - KiB | - KiB | [:x:](https://github.com/Titas22/AdventOfCode.jl/AdventOfCode.jl) |

> \* Algo time/memory shows the results of solution without the time taken to read the inputs from file.
> Parsing of the inputs is still included (from the `Vector{String}` or `Vector{ByteLine}` format)

---

The benchmarks have been measured on this machine:

```Bash
Julia Version 1.14.0-rc2
Commit ca0c5c992f (2026-12-27 11:39 UTC)
Platform Info:
    Model:  MSI GE66 Raider 10SFS
    OS:     Windows 11 Home 64-bit (10.0, Build 26100)
    CPU:    Intel(R) Core(TM) i9-10980HK CPU @ 2.40GHz (16 CPUs), ~3.1GHz
    GPU:    NVIDIA GeForce RTX 2070 Super
    Memory: 64.0 GB DDR4-3200 SDRAM

    LLVM: libLLVM-23.1.4 (ORCJIT, skylake)
```

---

## Previous Years

- [![2025: 16/24](https://img.shields.io/badge/🎄2025-⭐16/24-forestgreen?labelColor=darkred)](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2025/Summary.md)
- [![2024: 50/50](https://img.shields.io/badge/🎄2024-⭐50/50-forestgreen?labelColor=darkred)](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2024/Summary.md)
- [![2023: 45/50](https://img.shields.io/badge/🎄2023-⭐45/50-darkviolet?labelColor=darkred)](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2023/Summary.md)
- [![2022: 28/50](https://img.shields.io/badge/🎄2022-⭐28/50-darkviolet?labelColor=darkred)](https://github.com/Titas22/AdventOfCode.jl/blob/main/src/AoC_2022/Summary.md)
