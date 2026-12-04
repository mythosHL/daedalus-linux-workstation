# Patriot SSD performance baseline

**Date:** December 2, 2026  
**Drive:** Patriot Burst Elite 480 GB SATA SSD  
**Link:** negotiated SATA 3.0 Gb/s

## Sequential throughput

| Measurement | Observed result |
| --- | ---: |
| Direct-I/O sequential read | **264 MB/s** |
| Direct-I/O sequential write | **222 MB/s** |
| Repeat sequential write | 212 MB/s |

The recorded benchmark used `dd` with 4 MiB blocks and 256 blocks for writes, direct I/O and data synchronization at completion; read testing used direct I/O.

## Random 4 KiB I/O (`fio` 3.39)

| Metric | Read | Write |
| --- | ---: | ---: |
| IOPS | **4,473** | **9,317** |
| Throughput | 17.5 MiB/s | 36.4 MiB/s |
| Mean total latency | 214.52 µs | 98.06 µs |
| 99th percentile completion latency | 404 µs | 172 µs |
| Reported CPU utilization | 26.52% | 48.72% |
| I/O errors | 0 | 0 |

Random tests used direct I/O, libaio, queue depth 1 and 30-second runs. Random write used `end_fsync=1`, rather than synchronizing each individual write. Short-run, caching and durability limitations apply.

## Drive health

- SMART overall assessment: **PASSED**.
- Extended offline SMART self-test: **completed without error**.
- Reallocated, pending and uncorrectable sectors reported as zero; no logged CRC errors.
- Vendor-specific SMART attributes should be interpreted cautiously because the drive was not recognized in the database.

## No before/after speedup claim

**No measured original-HDD benchmark was recorded.** The documented 50% improvement refers to nominal capacity (320 GB to 480 GB), not speed. Do not infer a percentage speed gain from these SSD-only measurements.

## Replication notes

Benchmarks can create large temporary files and add unnecessary writes. Re-run only when needed, with sufficient disk space and a clearly chosen test file. The exact fio job files were not preserved in this report; therefore these numbers are a historical baseline, not a reproducibility claim about unspecified fio parameters.
