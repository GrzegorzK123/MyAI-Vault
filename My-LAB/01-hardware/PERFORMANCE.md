# Summary
## CPU benchmark (sysbench)

Test time: 60 s

| BM   | Wątki |  Events/s |
| ---- | ----: | --------: |
| BM01 |     1 |    524.01 |
| BM01 |     4 |  1,994.44 |
| BM02 |     1 |    832.45 |
| BM02 |    64 | 26,396.39 |
```mermaid
---
config:
  themeVariables:
    xyChart:
      plotColorPalette: "#808080, #1e88e5"
---
xychart-beta
title "CPU benchmark (sysbench, events/s)"
x-axis ["BM01 1T", "BM01 4T", "BM02 1T", "BM02 64T"]
y-axis "events/s" 0 --> 27000
bar "1 thread" [524.01, 0, 832.45, 0]
bar "multi-thread" [0, 1994.44, 0, 26396.39]
```


## Benchmark runs per BM
## BM01
```bash
apt install sysbench -y
```

```bash
sysbench cpu --cpu-max-prime=20000 --threads=1 --time=60 run
```

```text

sysbench 1.0.20 (using system LuaJIT 2.1.1700206165)

Running the test with following options:
Number of threads: 1
Initializing random number generator from current time


Prime numbers limit: 20000

Initializing worker threads...

Threads started!

CPU speed:
    events per second:   524.01

General statistics:
    total time:                          60.0011s
    total number of events:              31442

Latency (ms):
         min:                                    1.89
         avg:                                    1.91
         max:                                    4.30
         95th percentile:                        1.96
         sum:                                59996.79

Threads fairness:
    events (avg/stddev):           31442.0000/0.00
    execution time (avg/stddev):   59.9968/0.00
    
```

```bash
sysbench cpu --cpu-max-prime=20000 --threads="$(nproc)" --time=60 run
```

```
sysbench 1.0.20 (using system LuaJIT 2.1.1700206165)

Running the test with following options:
Number of threads: 4
Initializing random number generator from current time


Prime numbers limit: 20000

Initializing worker threads...

Threads started!

CPU speed:
    events per second:  1994.44

General statistics:
    total time:                          60.0016s
    total number of events:              119672

Latency (ms):
         min:                                    1.99
         avg:                                    2.01
         max:                                   10.60
         95th percentile:                        2.00
         sum:                               239988.86

Threads fairness:
    events (avg/stddev):           29918.0000/87.93
    execution time (avg/stddev):   59.9972/0.00
```

## BM02

```bash
sysbench cpu --cpu-max-prime=20000 --threads=1 --time=60 run
```

```
sysbench 1.0.20 (using system LuaJIT 2.1.1700206165)

Running the test with following options:
Number of threads: 1
Initializing random number generator from current time


Prime numbers limit: 20000

Initializing worker threads...

Threads started!

CPU speed:
    events per second:   832.45

General statistics:
    total time:                          60.0004s
    total number of events:              49948

Latency (ms):
         min:                                    1.17
         avg:                                    1.20
         max:                                    2.21
         95th percentile:                        1.23
         sum:                                59995.34

Threads fairness:
    events (avg/stddev):           49948.0000/0.00
    execution time (avg/stddev):   59.9953/0.00
```

```bash
sysbench cpu --cpu-max-prime=20000 --threads="$(nproc)" --time=60 run
```

```
sysbench 1.0.20 (using system LuaJIT 2.1.1700206165)

Running the test with following options:
Number of threads: 64
Initializing random number generator from current time


Prime numbers limit: 20000

Initializing worker threads...

Threads started!

CPU speed:
    events per second: 26396.39

General statistics:
    total time:                          60.0021s
    total number of events:              1583862

Latency (ms):
         min:                                    1.22
         avg:                                    2.42
         max:                                   23.43
         95th percentile:                        2.43
         sum:                              3839626.40

Threads fairness:
    events (avg/stddev):           24747.8438/88.74
    execution time (avg/stddev):   59.9942/0.00
